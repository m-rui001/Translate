#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 集合值 f-结构（{ ... } 内纵向排列若干 f-结构）
#let fset(..items) = math.mat(delim: "{", ..items.pos().map(x => (x,)))

// 结构共享标记：同一编号表示同一 f-结构
#let sh(x) = [#x#text(size: 6.2pt, fill: c-accent)[①]]

// 常用 f-结构片段
#let agrFem = fs(
  ("num", "sg"), ("case", "nom"), ("gend", "fem"), ("pers", "3")
)
#let agrTag = sh[agr]

#chap(5, [一致])
#byline[达格·豪格（Dag Haug）]
#affil[奥斯陆大学（University of Oslo）]

#abstract[
本章综述 LFG 中对一致（agreement）的处理。我们将展示，一致理论可以依据其在处理一致现象时如何运用对称性与特征共享来分类，而 LFG 通常选择一种对称但不共享特征的方案。其他议题包括 index/concord 区分、线性顺序与信息结构等非 f-结构因素对一致的影响、长距离一致，以及韦克斯勒（Wechsler）的一致标记原则。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Dag Haug. 2023. Agreement. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 193–218. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185942.
]

#sec[引言]

一致是这样一个语言现象：一组特征在两个不同的句法记号上得到形态实现，如我们在例 (1) 中所见。

#ex(1)[
  The boy loves the girl.\
  ‘那个男孩爱那个女孩。’
]

*boy* 和 *loves* 这两个词都实现了单数数特征。#footnote[我们在此依赖一种推理性、实现式的形态观（inferential, realizational view of morphology），根据这种观点，即使没有单数语素，*boy* 在形态上仍是单数。] 然而，这个特征只有在 *boy* 上才具有意义，它在此表明该名词短语指称一个单独的男孩；*loves* 只是与它一致，在这里是与它的主语一致。因此，一致是一种有方向的现象：控制项（controller，即 ‘boy’）具有一组有意义的特征，而目标项（target，即 ‘loves’）与这些特征保持一致。

“有意义”一词需要打些折扣来理解。我们也可能在纯句法特征（如格）上出现一致，或在控制项上固有但并不带有任何明显意义的特征（如性）上出现一致。但即便在这些情况下，我们也观察到方向性。考虑例 (2) 的拉丁语。

#ex(2)[
  拉丁语\
  #grid(columns: (auto, auto, auto), column-gutter: 1.4em, row-gutter: 0.16em, align: horizon,
    [rosa], [spinosa], [floruit],
    [rose:NOM;F;SG], [thorny:NOM;F;SG], [bloomed:PST;3SG],
  )\
  ‘那朵带刺的玫瑰开花了。’
]

在 rosa 和 spinosa 上实现的主格特征只有在 rosa 上才具有意义，因为它表明该名词短语的语法功能（主语）。相比之下，spinosa 的语法功能（附加语）是由其格与中心词的格一致这一事实给出的，而不是由某个特定的格特征给出的：如果该 NP 改为处于宾语位置，那么由于名词短语的语法功能改变，rosa 的格也会改变；而形容词 spinosa 的格也会改变，尽管其作为附加语的语法功能保持不变。最后，(2) 中的阴性性特征是控制项固有的、纯形式的属性：它不提供关于以 rosa 为中心词的名词短语的句法功能或意义的任何信息，而是 rosa 的一个不可变特征，属于词位所传达的信息的一部分。相反，形容词 spinosa 为这一特征进行屈折变化，并且可以根据其控制项的固有性而采取其他性特征。

语言表现出一致现象的主要领域有三个。第一，谓词—论元结构中的一致，其中一个或多个论元通常充当控制项，而谓词是目标项。第二，NP 内部的一致，其中中心名词通常控制限定词、量词、形容词和其他修饰语等目标项上的一致。第三，照应词与先行词之间的“照应一致”。后一种一致在 LFG 研究中很少受到关注，因此除其作为谓词—论元一致的一种历时来源具有相关性之外，本文基本上不予讨论。

在第 2 节中，我们将展示一致理论如何依据其在处理中如何运用对称性与特征共享来分类。第 3 节讨论许多 LFG 一致研究中所作的 index/concord 区分。虽然一致通常在 LFG 中于 f-结构层面处理，第 4 节讨论线性顺序和信息结构如何影响一致。第 5 节讨论一致标记的历时演变。第 6 节讨论长距离一致，这一现象表明特征共享可能在一致中发挥作用，以维持句法局部性。最后，第 7 节讨论韦克斯勒的一致标记原则，它对对称的一致分析构成挑战。

#sec[合一语法中的一致]

合一语法（unification-based grammars）中对一致的基本处理非常直接，因为我们只需确保控制项与目标项的相关特征实现合一（unify）。这通常通过规定功能描写来完成，这些描写把特征放在功能结构中的同一位置，即控制项的位置。例 (2) 的描写如例 (3) 所示，它们产生例 (4) 中的 f-结构。只显示相关特征。

#ex(3)[
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.45em, align: (left + top, left + top),
    [rosa],
    [
      $(arrow.t "pred") = "‘rose’"$\
      $(arrow.t "num") = "sg"$\
      $(arrow.t "case") = "nom"$\
      $(arrow.t "gend") = "fem"$
    ],
    [floruit],
    [
      $(arrow.t "pred") = "‘bloom〈subj〉’"$\
      $(arrow.t "subj num") = "sg"$\
      $(arrow.t "subj case") = "nom"$\
      $(arrow.t "subj pers") = 3$
    ],
    [spinosa],
    [
      $(arrow.t "pred") = "‘thorny’"$\
      $((arrow.t "adj" in arrow.t) "num") = "sg"$\
      $((arrow.t "adj" in arrow.t) "case") = "nom"$\
      $((arrow.t "adj" in arrow.t) "gend") = "fem"$
    ],
  )
]

#ex(4)[
  #align(center)[
    #fs(
      ("pred", "‘bloom〈subj〉’"),
      ("subj", fs(
        ("pred", "‘rose’"),
        ("num", "sg"),
        ("case", "nom"),
        ("gend", "fem"),
        ("pers", "3"),
        ("adj", fset(fs(("pred", "‘thorny’")))),
      )),
    )
  ]
]

在这种一致处理方式中，控制项特征与目标项特征之间具有对称性：某个特征值来自与控制项相关的功能描写、来自与目标项相关的功能描写，还是来自两者，都无关紧要。然而，一致特征并不共享（这里取 f-结构中结构共享的技术含义），而只是表示在 f-结构中的单一位置，即控制项的位置，这反映了一致的方向性。正是这种对称但不共享特征的一致处理方式，赋予了标准 LFG 分析以特有的风格，有别于从 Pollock (1989) 开始的派生传统中常见的分析以及 HPSG（Pollard & Sag 1994: chapter 2）中的分析。

在当前派生语法的方法中，控制项特征是解释性的（interpretable），而目标项特征是不可解释的（uninterpretable）。一致（Agree）机制把不可解释特征与相应的可解释特征匹配起来并删除它们。如果仍有不可解释特征残留，推导就会崩溃。因此，所有目标项特征都必须能在控制项上找到。但在拉丁语这种允许 pro-drop 的语言中，这迫使我们要设定若干仅在解释性的 pers 和 num 值上有所不同的空主语，仅仅是为了核查动词上相应的不可解释特征。Barlow (1988) 和 Pollard & Sag (1994: 64) 提出了同样的观点。Pollard 与 Sag 给出例 (5) 的波兰语例子，其中会假定动词与一个空主语一致。

#ex(5)[
  波兰语\
  #grid(columns: (auto, auto, auto), column-gutter: 1.6em, row-gutter: 0.16em, align: left,
    [kochałem], [kochałeś], [kochał],
    [I.M loved], [you.M loved], [he loved],
    [kochałam], [kochałaś], [kochała],
    [I.F loved], [you.F loved], [she loved],
  )
]

为了维持一种不对称的一致观，我们基本上被迫假定例 (5) 中的例子涉及多个语音上为空的代词性成分，动词的每一种不同形式对应一个空代词。

相比之下，在标准的 LFG 分析中，目标项特征本身就可以提供信息。回到例 (2) 的拉丁语例子，如果把主语 pro-drop 掉，得到简单句 *floruit* ‘它开花’，我们就会得到例 (6) 中的 f-结构。

#ex(6)[
  #align(center)[
    #fs(
      ("pred", "‘bloom〈subj〉’"),
      ("subj", fs(
        ("pred", "‘pro’"),
        ("num", "sg"),
        ("case", "nom"),
        ("pers", "3"),
      )),
    )
  ]
]

这个 f-结构直接来自例 (3) 中 *floruit* 的 f-描写，再加上与动词相关的一条可选描写 $(arrow.t "subj pred") = "‘pro’"$。num、case 和 pers 特征由目标项（动词）直接规定，无需在空主语上有匹配的特征，因此我们不必增加隐匿成分的数量。因此，很少有 LFG 研究者采用匹配目标项与控制项特征的不对称机制，尽管 LFG 框架以约束方程（constraining equations）的形式提供了这样一种机制。不过，我们将在第 3 节看到，一些关于特征不确定性和并列的理论实际上确实需要使用约束方程，至少是为了处理特征消解（feature resolution）。更实质地说，Wechsler (2011) 主张控制项特征的缺失会产生语法效应。这就要求对不对称性作出更深的承诺。我们将在第 7 节讨论他的提议。

标准 LFG 处理在把目标项特征与控制项特征视为对称这一点上与最简方案形成对比，同时也有别于 HPSG 中常见的一种基于目标项与控制项之间一致特征结构共享的处理。在 LFG 环境中，我们可以通过把一致特征嵌入一个要在目标项与控制项之间结构共享的特征 agr 来得到这样的分析。如果我们假定谓词—论元一致与 NP 内部一致都涉及结构共享，就会得到例 (7) 而非例 (4) 中的 f-结构。

#ex(7)[
  #align(center)[
    #fs(
      ("pred", "‘bloom〈subj〉’"),
      (agrTag, agrFem),
      ("subj", fs(
        ("pred", "‘rose’"),
        (agrTag, agrFem),
        ("adj", fset(fs(("pred", "‘thorny’"), (agrTag, agrFem)))),
      )),
    )
  ]
]

在 HPSG 传统中，Kathol (1999) 主张这样的处理。他的主要论点是，在许多情况下，目标项与控制项的形态可以说是“相同的”（例如 ros-a 和 spinos-a 中的 -a 词尾）。这在名词短语内部一致中尤为常见，但偶尔也出现在谓词—论元一致中，参见例 (8)。

#ex(8)[
  斯瓦希里语（Kathol 1999: ex. 14，原引自 Welmers 1973: 171）\
  a. #grid(columns: (auto, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.14em, align: left,
    [Kikapu], [kikubwa], [kimoja], [kilianguka.],
    [basket], [large], [one], [fell],
  )\
  ‘一个大的篮子掉了下来。’\
  b. #grid(columns: (auto, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.14em, align: left,
    [Vikapu], [vikubwa], [vitatu], [vilianguka.],
    [baskets], [large], [three], [fell],
  )\
  ‘三个大的篮子掉了下来。’
]

在这种例子中，尽管形态相同，它却必须在不同位置贡献不同的功能描写，因为一致构式被内建在方程中。相比之下，如果我们假定结构共享，从形态到功能描写的映射就变得一致了：拉丁语中的 -a 和斯瓦希里语中的 ki- 总是把它们的特征贡献给它们所实现的成分的 agr 特征结构，而一致则通过在适当构型中要求 agr 结构的结构共享来捕捉。

我们可以假定所有一致都以这种方式运作，但由于目标项与控制项特征的形态同一性在名词短语内部一致中要常见得多，因此也可能只在名词短语内部假定特征共享，而不在谓词—论元一致中假定。例 (9) 说明了这一点。

#ex(9)[
  #align(center)[
    #fs(
      ("pred", "‘bloom〈subj〉’"),
      ("subj", fs(
        ("pred", "‘rose’"),
        (agrTag, agrFem),
        ("adj", fset(fs(("pred", "‘thorny’"), (agrTag, agrFem)))),
      )),
    )
  ]
]

agr 特征束在 NP 内部结构共享，但在动词与 NP 之间不共享。这是许多 HPSG 研究（例如 Pollard & Sag 1994 和 Wechsler & Zlatić 2003）所采取的做法。很自然可以把这一差异与我们在第 3 节讨论的 index/concord 区分联系起来：按照那种观点，例 (9) 的 agr 特征将分成两个特征束，concord（通常与 NP 内部一致相关）和 index（通常与谓词和论元之间的一致相关），并且我们可以假定只有 concord 一致涉及结构共享。#footnote[注意，Wechsler & Zlatić (2003: 145) 说“主谓一致……是以结构共享为模型来刻画的”，尽管从 Wechsler & Zlatić (2003: 21) 可以清楚看出，他们并不假定动词带有自己的人称和数特征。我在这里假定“结构共享”是被宽松地用来指特征的共同规定（cospecification）。]

Kathol 的论证本质上是关于如何最好地刻画形态—句法接口的架构性论证。它并未被 LFG 传统所采纳。关于这一主题最明确的工作 Dalrymple et al. (2019: Chapter 12) 采用传统的 LFG 方法，因而设定了复杂的所谓 m-特征（要映射到功能描写的形态特征）。也就是说，动词的第一人称复数形式与例 (10) 中的 m-特征相关联。

#ex(10)[
  m-agr:⟨agr(su):{pers:1, num:pl}⟩
]

因此，这一形式不仅携带关于它所贡献的特征（第一人称和复数）的信息，还携带关于它在何处贡献这些特征（在这里是贡献给主语）的信息。所以，ros-a 和 spinos-a 中的 -a（或 (8) 中的 ki- 和 vi-）不可能有统一的表示，因为它们把相同的特征贡献到了不同的位置。在结构共享方案中，我们可以有统一的表示（无论是相关语素还是范式推断，取决于你对形态的看法），例如 -a 只与主格、单数、阴性特征相关联，而迫使一致的特性共享来自相关的一致构式。但正如例 (10) 所示，我们并不需要结构共享：不借助它也能捕捉同样的事实，代价只是（轻微地）复杂化形态—句法接口。

除架构问题之外，结构共享方案在某些情况下还会作出不同的经验预测，因为同一个句法位置可以同时是两个涉及同一特征的不同一致过程的目标项和控制项，从而产生所谓的长距离一致。我们将在第 6 节回到这一点。

总而言之，标准 LFG 处理是对称的但不共享特征：它建立在由（可能来自多个来源，即控制项和一个或多个目标项的）定义方程把特征贡献到单一语法位置的基础之上。除特殊构式外，几乎没有压力去改变这一点，但跨语言一致现象的复杂性已经导致它在许多不同方向上扩展。

#sec[index、concord 与并列]

名词性控制项有可能在不同目标项上触发同一特征的不同值，如例 (11) 的塞尔维亚-克罗地亚语例子所示（引自 Wechsler & Zlatić 2003: 5）。

#ex(11)[
  塞尔维亚-克罗地亚语\
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.75em, row-gutter: 0.15em, align: left,
    [Ta], [dobra], [deca], [su], [došla.],
    [that:F;SG], [good:F;SG], [children:(F;SG)], [AUX;3PL], [come:PRF;PTCP;N;PL],
  )\
  ‘那些好孩子来了。’
]

这里，名词 deca ‘孩子’ 在限定词和形容词上触发阴性单数一致，但在谓词上触发中性复数一致。#footnote[不过要注意，在塞尔维亚-克罗地亚语中阴性单数和中性复数是同音合并（syncretic）的。讨论见 Alsina & Arsenijević (2012a,b) 和 Wechsler & Zlatić (2012)。] 这样的例子要求我们设定两套不同的一致特征束，通常称为 index 和 concord（Pollard & Sag 1994, Kathol 1999, Wechsler & Zlatić 2003）。index 和 concord 都是句法特征，在 LFG 中于 f-结构层面建模，但直觉是：index 特征与语义关系更密切，是与名词短语的指称相关的特征，通常包括性、人称和数（但不包括格）。相比之下，concord 特征与形态类别关系更密切，通常包括性、数和格（但不包括人称）。根据 Wechsler (2011)，这一区分反映了目标项上形态的历史来源：在 index 一致的情况下通常来自并入的代词，而在 concord 一致的情况下则来自名词分类词（以及其他来源）。concord 与 index 的另一差异在于，concord 一致通常出现在 NP 内部，而 index 特征通常与谓词—论元一致相关。

由于性和数同时出现在 index 和 concord 中，它们在这些语境中可能取不同的值，例 (11) 就是这种情况。该例中 ta dobra deca 的 f-结构如例 (12) 所示。

#ex(12)[
  #align(center)[
    #fs(
      ("concord", fs(("gend", "fem"), ("num", "sg"), ("case", "nom"))),
      ("index", fs(("gend", "neut"), ("num", "pl"), ("pers", "3"))),
    )
  ]
]

值得指出的是，尽管 index 在某种意义上比 concord 更“接近”语义，但两者都是句法特征，都在 f-结构层面表示。除了这两种一致之外，还有必要设定第三种语义/语用的一致。这在代词—先行词一致中尤为常见。例如，塞尔维亚/克罗地亚语的指小名词 devojče ‘女孩’ 可以用中性代词来指称（反映其 index 的 gend 特征），也可以用阴性代词来指称（反映其先行词的意义）。LFG 中的许多工作在 index/concord 区分不相关时使用像例 (4) 这样的表示作为简化，但实际的一致研究一般都假定了这一区分。不过，Alsina & Arsenijević (2012a,b) 反对设置两套句法一致特征。为 index/concord 区分辩护的反驳，见 Wechsler & Zlatić (2012) 和 Hristov (2013)。

虽然 deca 这样的词似乎是在词库中规定为具有不同的 index 和 concord 特征，但这一区分的另一个重要动因来自并列结构中的不同行为。考虑例 (13)，引自 Belyaev et al. (2015: 36)。

#ex(13)[
  This/\*These man and woman are/\*is eating sushi.\
  ‘这个/\*这些男人和女人正在吃寿司。’
]

例 (13) 中的并列名词短语由两个单数名词构成。限定词必须与其中每个名词保持单数数一致，而谓词必须与作为一个整体的并列结构保持复数数一致。这表明，与 NP 内部一致相关的 concord 的 num 是单数，而与谓词一致相关的 index 的 num 是复数。

为了推导出数上的这种 concord/index 区分，King & Dalrymple (2004) 提出 index 特征是非分配性的（nondistributive），即它们不仅是各个并列项的、也是整个并列结构的特征，其依据是特征消解规则；而 concord 特征是分配性的（distributive），即它们是个别并列项的属性，而不是整个并列结构的属性。也就是说，两个单数 NP（如 man and woman）的并列不能触发复数限定词（#text[\*These man and woman]），因为限定词按 concord 一致。然而，如果该并列结构作主语，它确实会触发动词上的复数数一致，因为整个并列结构在 index 中带有 num pl 特征，不同于两个并列项的单数特征，如例 (14) 所示。

#ex(14)[
  #align(center)[
    #fs(
      ("index", fs(("num", "pl"))),
      ("", fset(
        fs(
          ("pred", "‘woman’"),
          ("concord", fs(("num", "sg"))),
          ("index", fs(("num", "sg"))),
        ),
        fs(
          ("pred", "‘woman’"),
          ("concord", fs(("num", "sg"))),
          ("index", fs(("num", "sg"))),
        ),
      )),
    )
  ]
]

这就提出了一个问题：并列结构的特征如何与并列项的特征相关联。分配性与非分配性特征的区分最初由 Dalrymple & Kaplan (2000) 引入，他们使用集合值特征来对并列中的不确定性和特征消解同时建模。例如，人称特征被处理为原子标记 $S$（表示“说话者”）和 $H$（表示“听话者”）之上的集合。在诸如英语或西班牙语这类第一人称复数没有排除式/包括式区分的语言中，这些原子上的集合按例 (15) 解释。#footnote[Dalrymple & Kaplan (2000) 的系统在需要时也可以把第一人称排除式刻画为 $\{S\}$。]

#ex(15)[
  #grid(columns: (auto, 1fr), column-gutter: 1.4em, row-gutter: 0.2em, align: (left + horizon, left + horizon),
    [$\{S, H\}$], [第一人称],
    [$\{H\}$], [第二人称],
    [$\{\}$], [第三人称],
  )
]

按照这种解释，特征消解对应于集合并运算，并且可以在并列的短语结构规则中编码，如例 (16) 所示。

#ex(16)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.7em, align: horizon,
    [NP], [→],
    [#grid(columns: (auto,), row-gutter: 0.12em, align: center,
      [NP],
      [#text(size: 8.0pt)[$arrow.t = arrow.b$]],
      [#text(size: 8.0pt)[$(\u{2193} "person") subset.eq (\u{2191} "person")$]],
    )],
    [CONJ],
    [#grid(columns: (auto,), row-gutter: 0.12em, align: center,
      [NP],
      [#text(size: 8.0pt)[$arrow.t = arrow.b$]],
      [#text(size: 8.0pt)[$(\u{2193} "person") subset.eq (\u{2191} "person")$]],
    )],
  )
]

由于例 (15) 中的值按集合包含关系排序，我们在消解中得到一种层级效应：第二人称与第三人称消解为第二人称，第一人称与第二/第三人称消解为第一人称。

值得指出的是，这要求目标项特征如例 (17) 中的第一人称示例词条那样用约束方程来陈述。

#ex(17)[
  $(arrow.t "person") =_c \{ "S", "H" \}$
]

如果目标项特征像标准方法那样以构造性方式（constructively）陈述，那么第一人称动词就会与两个第二人称形式的并列相容，因为第一人称会把 person 特征设为 $\{S, H\}$，而每个并列项只需核查 $\{H\}$ 是该集合的子集即可。换句话说，基于集合的方法要求我们放弃对称的一致观，因此会像上文讨论的其他不对称一致方法一样，在 pro-drop 之类的问题上遇到类似的麻烦。

基于普通特征结构而非集合的另一种特征消解方案，乍看之下似乎不需要约束方程。特别是，Dalrymple et al. (2009) 建议使用普通 LFG 特征来编码 Dalrymple & Kaplan (2000) 分析中本来属于集合成员关系的内容，并以那种方式处理特征不确定性。Sadler (2011) 把这一方法扩展到并列。例如，在冰岛语这类语言中，任何不同性的名词并列都消解为中性，基于集合的方法会假定如例 (18) 所示的值。

#ex(18)[
  #grid(columns: (auto, 1fr), column-gutter: 1.4em, row-gutter: 0.2em, align: (left + horizon, left + horizon),
    [$\{M, F\}$], [中性],
    [$\{M\}$], [阳性],
    [$\{F\}$], [阴性],
  )
]

这可以通过把性分解为两个特征 m 和 f 来翻译成标准特征结构，如下所示。

#ex(19)[
  #grid(columns: (auto, auto, 1fr), column-gutter: 0.6em, row-gutter: 0.25em, align: (left, left + horizon, left + horizon),
    [a.], [中性：], [#fs(("m", "−"), ("f", "−"))],
    [b.], [阳性：], [#fs(("m", "+"), ("f", "−"))],
    [c.], [阴性：], [#fs(("m", "−"), ("f", "+"))],
  )
]

随后，消解规则将规定：对于每个性特征，如果所有并列项都为 +，则集合也被赋值为 +；否则集合被赋值为 −。然而事实证明，明确陈述这条消解规则需要使用约束方程，即一条蕴涵约束。#footnote[所需消解规则的形式化见 Dalrymple et al. (2019: 640)。] 尽管如此，情况仍与基于集合的解决方案不同，因为目标项和作为控制项的并列项上的方程都是构造性的。只有消解规则使用了约束方程，这表明即使在 LFG 这样的声明性理论中，特征消解也需要一种过程性方法：#footnote[在 LFG 中一般性地使用约束方程，一直被视为“一种抗拒纯声明性分析的动态残留”（Blackburn & Gardent 1995: 44）。] 首先构造并列项，然后才能计算并列结构的特征。另一方面，一致机制本身不需要约束方程，而且由于目标项特征仍以构造性方式规定，我们不会遇到 pro-drop 的问题。

#sec[f-结构之外的因素]

虽然一致通常依据 f-结构关系来确定，但人们普遍承认其他因素也相关，尤其是线性顺序/c-结构以及信息结构。

#subsec[线性顺序]

线性顺序可能与一致相关，这一点由所谓单一并列项一致（single conjunct agreement）所表明。例 (20)–(21) 给出一些出自 Kuhn & Sadler (2007) 的例子。

#ex(20)[
  捷克语\
  #grid(columns: (auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.5em, row-gutter: 0.14em, align: left,
    [Na], [rohožce], [seděla], [kočka], [a], [pes.],
    [on], [mat], [was.sitting:F;SG], [cat:F;SG], [and], [dog:M;SG],
  )\
  ‘猫和狗正坐在垫子上。’
]

#ex(21)[
  葡萄牙语\
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.14em, align: left,
    [os], [mitos], [e], [lendas], [brasileiras],
    [the:M;PL], [myth:M;PL], [and], [legend:F;PL], [Brazilian:F;PL],
  )\
  ‘巴西神话与传说’
]

在例 (20) 的捷克语中，谓词 seděla 只与最近的主语并列项 kočka 一致。在例 (21) 的葡萄牙语中，限定词与其最近的并列项（第一个并列项）一致，而后置形容词与第二个并列项一致，后者同样是最近的并列项。像例 (21) 这样的例子表明，我们不能简单地挑出一个特定的并列项并使之可用于一致：相关的是目标项与控制项之间的距离。

Kuhn & Sadler (2007) 讨论了早期对单一并列项一致的处理，并提出一种解决方案：不仅把特征分为标准的分配性/非分配性类别，还区分左边缘（left-peripheral）、右边缘（right-peripheral）和基于邻近性的特征。Dalrymple & Hristov (2010) 则免除了以这种方式划分特征的需要，转而为新的 f-结构路径描写提供定义。例如，$f(L)$ 的定义如例 (22) 所示。

#ex(22)[
  $f(L) quad equiv quad f in^* not [(arrow.l in) ≺_f arrow.r]$
]

这里，$in^*$ 挑出集合中任意层级嵌入的成员（以处理嵌套并列）；Kleene 星号还允许零层嵌入，这将使 $f(L)$ 直接指 $f$。然而，如果挑选的是集合成员，它必须是 $f$ 的最左成员。这是通过离路径约束 $not [(arrow.l in) ≺_f arrow.r]$ 实现的，该约束表示：在（可能嵌套的）并列路径的任何一点上，都不能存在其他 f-先于（f-precede）我们所挑选成员（$arrow.r$）的并列项（$arrow.l in$）。因此，如果 $f$ 不是集合，$f(L)$ 就等于 $f$；但如果 $f$ 是集合，$f(L)$ 可以是整个集合 $f$ 或其最左成员。这允许对可选左并列项一致建模。我们也可以通过定义 $f_L$ 来捕捉强制左并列项一致，$f_L$ 与 $f(L)$ 相同，只是永远不能指集合（所以 $f_L$ 总是挑选 $f$ 的最左成员）。类似地，我们可以通过反转 f-先序关系来定义 $f_R$ 和 $f(R)$，最后把 $f_C$（最近并列项）定义为：如果 $arrow.b$ f-先于 $f_L$，则为 $f_L$；如果 $f_R$ f-先于 $arrow.b$，则为 $f_R$。这一解决方案使得无论相关的一致特征是否为分配性的，都可以描写（可选的或强制的）单一并列项一致，而且无需改变 LFG 的形式体系。

考虑例 (21) 的 f-结构。

#ex(23)[
  #align(center)[
    #fs(
      ("", fset(
        fs(
          ("pred", "‘myth’"),
          ("concord", fs(("num", "pl"), ("gend", "m"))),
        ),
        fs(
          ("pred", "‘legend’"),
          ("concord", fs(("num", "pl"), ("gend", "f"))),
        ),
      )),
      ("adj", fset(fs(("pred", "‘Brazilian’")))),
    )
  ]
]

这个 f-结构满足例 (24) 中 brasileiras 的功能描写。

#ex(24)[
  $((arrow.t "adj")_C "concord num") = "pl"$\
  $((arrow.t "adj")_C "concord gend") = "f"$
]

$(arrow.t "adj")$ 以通常方式指中心词的 f-结构，而下标 $C$ 随后确保我们选择最近的并列项；如果 $(arrow.t "adj")$ 不是集合，下标 $C$ 就不会产生任何效果。

#subsec[信息结构]

除了 c-结构/线性顺序之外，信息结构在许多语言中与一致过程也相关，正如 Dalrymple & Nikolaeva (2011) 所讨论的那样。在他们的架构中，话语功能在 s-结构层面被建模为特征，并且可以通过 $sigma$ 投射从 f-结构访问。Dalrymple & Nikolaeva (2011: 123) 给出了伊捷尔缅语（Itelmen）中第三人称单数话题性旁格一致标记的描写，如例 (25) 所示。

#ex(25)[
  $(arrow.t "obl pers") = 3$\
  $(arrow.t "obl num") = "sg"$\
  $(((arrow.t "obl"))_sigma "df") = "topic"$
]

更复杂的模式也是可能的。伊捷尔缅语中的宾语一致只是有选择地表明宾语的的话题性，但它确实表明不存在旁格话题。这由例 (26) 中第一人称单数宾语一致标记的描写来捕捉。

#ex(26)[
  $(arrow.t "obj pers") = 1$\
  $(arrow.t "obj num") = "sg"$\
  $not [(((arrow.t "obl"))_sigma "df") = "topic"]$\
  $((((arrow.t "obj"))_sigma "df") = "topic")$
]

除了先序关系和信息结构角色之外，LFG 分析还表明，一致可能对其他因素敏感，例如邻接性（直接先序）以及基于人称和语法功能的各种显著度层级。Broadwell et al. (2011) 和 Belyaev (2013) 分别分析了卡克奇克尔语（Kaqchikel）和达尔格瓦语（Dargwa）中的这类模式，并展示了如何用附加优选论（OT）的 LFG 来捕捉它们。

#sec[历时演变：语法一致与照应一致]

比较语言学中有一个长期存在的观察（Bopp 1933 [1857]）：谓词—论元结构中的一致标记（即 index 一致）源自并入的代词。也就是说，我们有一种从与移位名词短语之间的照应一致（*The man, he came*）到语法一致（*The man he-came*）的演变。正如 Bresnan & Mchombo (1987) 所指出的，LFG 非常适合捕捉这一发展，因为（与许多其他形式框架不同）代词和一致标记非常相似，但又有区别，而这种区别会产生关于照应一致与语法一致之间差异的明确预测。特别是，并入的代词总是引入一个语义形式（pred ‘pro’），而一致标记则不引入语义形式，或者只是有选择地引入（如果该语言允许 pro-drop）。在其他方面，一致标记和并入代词都引入相关的一致特征。Bresnan & Mchombo (1987) 主张，在齐切瓦语（Chichewa）中，主语一致是语法性的、强制性的，而宾语一致是照应性的、可选的。他们用例 (27) 中的词条来表示主语标记（SM）和宾语标记（OM）。#footnote[我们采用这样的约定：把主语标记和宾语标记这类次词库单位当作句法树中的节点来处理，其中 $arrow.b$ 表示它们自身的 f-结构，$arrow.t$ 表示它们所依附的词项的 f-结构，Bresnan et al. (2016) 的呈现也采用了这种做法。]

#ex(27)[
  #grid(columns: (auto, 1fr), column-gutter: 0.9em, row-gutter: 0.3em, align: (left + top, left + top),
    [SM-],
    [
      $(arrow.t "subj") = arrow.b$ \
      $(arrow.b "index") = alpha$ \
      $((arrow.b "pred") = "‘pro’")$
    ],
    [OM-],
    [
      $(arrow.t "obj") = arrow.b$ \
      $(arrow.b "index") = alpha$ \
      $(arrow.b "pred") = "‘pro’"$
    ],
  )
]

从历时的观点看，主语标记和宾语标记反映了从代词到一致形态的语法化路径上的不同阶段：宾语标记已经失去了 c-结构上的独立性，但在 f-结构上仍然在各方面都是一个代词，贡献自己的 pred 值。主语标记则更进一步，其 pred 值贡献变成了可选的。两个阶段的形式表示之间有清楚的联系，它们之间的关系很好地契合了语法化过程中“漂白”（bleaching）或“内容丧失”的直觉概念。

与此同时，两种表示之间的微妙差异，再加上齐切瓦语的一些其他独立属性，足以预测主语一致与宾语一致之间的若干差异。第一，由于齐切瓦语句子结构由一个主语 NP、一个中心词前置的 VP 和一个话题 NP 构成（顺序任意），只要没有宾语标记，NP 宾语就必须直接出现在动词之后（即 VP 内部）。但当有宾语标记时，该标记才是真正的宾语，而表面上出现的 NP 宾语则是照应关联的话题，因此可以出现在小句的任何位置。

第二，由于宾语标记是一个轻量的（即并入的）照应代词，它阻止了独立代词在这一功能中的使用，其效果是独立宾语代词专用于焦点和对比话题的情况。#footnote[不过，正如一位审稿人所指出的，这种阻断效应在 Bresnan & Mchombo (1987) 中并未形式化。] 主语标记则没有这样的效应。第三，宾语可以在原位被提问，但只有在没有宾语标记时才可以。所有这些预测都在齐切瓦语中得到了证实。

总之，LFG 框架使我们能够理解与受支配语法功能相关的语法一致和与话语功能相关的照应一致之间的根本差异，同时提供一条从前者的后者的合理历时路径，与我们在语言演变中观察到的情况一致。注意，这一分析关键依赖于把主语标记处理为在真代词（带有 pred ‘pro’ 特征）和一致标记（不带该特征）之间具有歧义。这一点一般适用于 pro-drop 的 LFG 分析。Toivonen (2000) 通过指出芬兰语领属结构的情况为这种“词汇分裂”分析提供了动因，在那里一致标记与后缀代词在其他特征上也有所不同。关于 pro-drop 的 LFG 分析，更多内容见 Toivonen 2023 [本卷]。

#sec[特征共享的作用？——一致域]

与 LFG 的一般哲学一致，形式体系本身并不以任何方式限制一致域如何定义。我们可以很容易地写出强制纯线性一致的约束（例如与最近的 NP 一致，不论其语法功能如何），或跨无界域的一致（例如与 comp\* subj 一致）。这样做的一个优点是，LFG 在捕捉令人惊讶的一致关系时毫无困难，例如阿尔奇语（Archi）中的情况：其一致目标包括若干第一人称形式的混合集合、一些副词性成分、一个强调助词和一个后置词，它们都与各自小句中的绝对格成分一致。例 (28) 展示了根据 Sadler (2016) 给出的人称与格代词的词条，其中假定绝对格论元承担语法功能 piv。

#ex(28)[
  #grid(columns: (auto, 1fr), column-gutter: 0.9em, align: (left + top, left + top),
    [d-ez],
    [
      $(arrow.t "pred") = "‘pro’"$\
      $(arrow.t "num") = "sg"$\
      $(arrow.t "pers") = 1$\
      $(arrow.t "case") = "dat"$\
      $(((arrow.t "PathOut") "piv gend")) = "ii"$\
      $(((arrow.t "PathOut") "piv num")) = "sg"$
    ],
  )
]

也就是说，第一人称与格代词与一个 piv 论元一致，该论元是通过先沿 PathOut 向上找到的；PathOut 定义为 $\{"subj" \| "obj" \| "obl" \| "obl obj"\}$。例 (29) 是一个例子，其中嵌入在 PP（obl obj）中的第一人称代词与绝对格一致。

#ex(29)[
  阿尔奇语\
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.14em, align: left,
    [d-ez], [χir], [d-e<r>qˁa-r-ši], [d-i],
    [ii.sg-1sg.dat], [behind], [ii.sg-<ipfv>go-ipfv-cvb], [ii.sg-be.pres],
  )\
  ‘她走在我后面。’
]

第一人称与格代词带有人类阴性类的 ii 名词类别标记 d-，因为它与绝对格论元“她”（仅通过动词上的一致来表达）一致，而与说话者的性无关。方程 $(((arrow.t "obl obj") "piv gend")) = "ii"$ 捕捉了这一点。但是，在因结构共享而不能唯一指称的情况下，使用由内向外（inside-out）功能不确定性可能会有问题。这类复杂的一致路径还需要更多研究。

Sadler (2016) 的方法原则上可以扩展出跨越小句边界的路径（所谓长距离一致）。然而，我们能写出这样的方程并不意味着我们应该这样做。语法过程的局部性在 LFG 中仍然是一个重要的理论关切，即便它没有被硬编码到形式体系中。Haug & Nikitina (2015) 主张，如果假定一致过程是结构共享，那么若干所谓长距离一致的例子都可以得到局部处理。他们的主要例子涉及拉丁语中所谓的“优势分词”（dominant participle）构式，#footnote[Haug & Nikitina (2015) 还主张同样的分析可能适用于特塞兹语（Tsez）、帕萨马科迪语（Passamaquoddy）和因努-艾蒙语（Innu-Aimûn）中的长距离一致，这些现象在生成语法文献中已被广泛讨论（Branigan & Mackenzie 2002, Bruening 2001, Polinsky & Potsdam 2001）。] 其中名词与分词构成一个非限定小句，该小句以分词为中心词，却带有多数名词的一致特征。

#ex(30)[
  拉丁语（Sall., Cat 48.4）\
  #grid(columns: (auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.45em, row-gutter: 0.14em, align: left,
    [ne], [eum], [Lentulus], [et], [Cethegus], [… deprehensi], [terrerent],
    [lest], [him:ACC], [L.:NOM;M], [and], [C.:NOM;M], [captured:\ NOM;M;PL], [frighten:\ IMPF;SUBJ;3PL],
  )\
  ‘以免伦图卢斯和凯特古斯被捕一事使他惊恐。’
]

根据 Haug & Nikitina (2015) 的分析，Lentulus et Cethegus…deprehensi（‘伦图卢斯和凯特古斯被捕’）是一个充当主句动词 terrerent 主语的小句。然而，与拉丁语中其他小句主语不同，它并不在谓词上触发默认的第三人称单数一致。相反，主句动词是复数，这意味着它要么与嵌入主语 Lentulus et Cethegus 一致，要么嵌入主语的复数特征以某种方式转移到了谓词 deprehensi 上。deprehensi 确实带有形态上的复数标记，但在标准的、不共享特征的一致处理方法中，这个特征只会在主语（控制项）位置起作用。如果我们转而假定这类一致中的特征在目标项和控制项中都起作用，那么目标项又可以转而充当另一个以主句动词为目标项的一致过程的控制项。这就产生例 (31) 中的 f-结构。

#ex(31)[
  #align(center)[
    #fs(
      ("pred", "‘frighten〈subj, obj〉’"),
      ("obj", fs(("pred", "‘pro’"))),
      ("subj", fs(
        ("pred", "‘be.captured〈subj〉’"),
        (agrTag, ""),
        ("subj", fs(("pred", "‘L.-and-C.’"), (agrTag, ""))),
      )),
    )
  ]
]

Lentulus et Cethegus 与 deprehensi 之间的结构共享一致，使一致特征在相对于主句动词的 subj agr 这个 f-结构中可用，因此主句中可以有正常的谓词—主语一致。原则上，那种一致也可以是结构共享，但由于表观上的长距离一致只能在分词小句中正面证明，Haug & Nikitina (2015) 对此持保留态度。不过，Alsina & Vigo (2014, 2017) 把类似的特征共享一致方案扩展到了限定动词的一致。有趣的是，他们主张采用结构共享的理由不同：在某些情况下，例如加泰罗尼亚语的系词倒装和冰岛语的提升构式，控制项无法在词库中规定，而是由作用于全局 f-结构的 OT 约束决定。他们认为，这支持这样一种观点：目标项和控制项在词库中规定各自 agr 的特征，然后由 OT 约束决定哪些 agr 结构应当相互链接。最后，Sadler (2019) 也采用特征共享的一致处理方式，来解释现代标准阿拉伯语中一个目标形容词与两个不同控制项一致的形容词性构式。

#sec[对对称性的挑战：一致标记原则]

Wechsler (2011) 提出了例 (32) 中的原则，称为一致标记原则（Agreement Marking Principle）。

#ex(32)[
  #block(width: 92%, inset: (left: 0.8em), stroke: (left: 1.2pt + c-line))[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    一致由控制项的一个句法特征驱动，前提是控制项具有这样的特征。如果控制项缺少这样的特征，那么目标项的一致屈折在语义上被解释为刻画控制项的所指。
  ]
]

借助这一原则，Wechsler 试图解释所谓的混合一致（mixed agreement），即礼貌复数代词在动词上触发复数一致，却在另一个目标项（例如例 (33) 法语中的谓语形容词）上触发单数一致的情况。

#ex(33)[
  法语\
  #grid(columns: (auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.14em, align: left,
    [Vous], [êtes], [loyal.],
    [you.PL], [are.2PL], [loyal.M.SG],
  )\
  ‘您（单数、正式、男性）很忠诚。’
]

如果假定 vous 带有能够控制动词上 index 一致的 index 的 num pl 特征，却不带 concord 的 num 特征，那么谓语形容词就没有了一致控制项，从而允许语义一致，这一模式便由一致标记原则推出。此外，一致标记原则还解释了所谓的“礼貌复数概括”（polite plural generalization）：不存在#footnote[类型学数据见 Wechsler (2011: Section 2.1)。]具有相反模式的语言，即礼貌复数代词在形容词上触发复数一致却允许动词上出现单数一致，或者更一般地按照 Wechsler 的说法，在任何一个带有人称特征的目标项上允许单数一致。这一礼貌复数概括之所以成立，是因为代词必然带有 index 特征，而任何人称目标项都必须是 index 目标项。

把一致标记原则形式化需要使用约束方程。Wechsler 对法语阴性定冠词 la 的分析如例 (34) 所示，其中 $"female"(arrow.t_sigma)$ 是对相关语义资源的一种简化表示，该资源确保指称对象被解释为女性。

#ex(34)[
  #grid(columns: (auto, 1fr), column-gutter: 0.9em, align: (left + top, left + top),
    [la],
    [
      $(arrow.t "gend") =_c "f" ∨ ["female"(arrow.t_sigma) ∧ ¬ (arrow.t "gend")]$
    ],
  )
]

其思想是，当 la 与一个词库中规定为阴性的名词（如 sentinelle ‘哨兵’）组合时，阴性特征不在语义上得到解释；但当它与一个不具有性特征的名词（如 professeur ‘教师’）组合时，它就会在语义上得到解释。然而，这导致我们离开 LFG 中传统的对称一致处理方式，转向与派生句法相关的不对称处理方式。

正如 Wechsler 所指出的，一致标记原则本身并不是一条描写性概括，因为控制项 NP 上某个一致特征的有无并不总是可以直接观察到，而是取决于对该 NP 的语法分析。然而，标准 LFG 分析激进的对称性质允许出现根本没有控制项 NP 的情况。这正是我们在例 (6) 中对 floruit 的标准分析里所看到的。标准分析中动词的词条将如例 (35) 所示。

#ex(35)[
  #grid(columns: (auto, 1fr), column-gutter: 0.9em, align: (left + top, left + top),
    [floruit],
    [
      $(arrow.t "pred") = "‘bloom〈subj〉’"$\
      $(arrow.t "subj case") = "nom"$\
      $(arrow.t "subj num") = "sg"$\
      $(arrow.t "subj pers") = 3$\
      $((arrow.t "subj pred") = "‘pro’")$
    ],
  )
]

在传统 LFG 分析中（第 5 节讨论的照应一致的历时分析也以此为基础），根本不存在控制项：控制项是由目标项构造出来的。如果我们修改例 (35)，按照一致标记原则来解释数和人称一致，就会得到例 (36)，其中 $"non-participant"(arrow.t_sigma)$ 是某种语义资源的简写，该资源确保主语指称对象不同于话语参与者（说话者或听话者）。

#ex(36)[
  #grid(columns: (auto, 1fr), column-gutter: 0.9em, align: (left + top, left + top),
    [floruit],
    [
      $(arrow.t "pred") = "‘bloom〈subj〉’"$\
      $(arrow.t "subj case") = "nom"$\
      $(arrow.t "subj pers") =_c 3 ∨ ["non-participant"(arrow.t_sigma) ∧ ¬ (arrow.t "subj pers")]$\
      $(arrow.t "subj num") =_c "sg" ∨ ["non-participant"(arrow.t_sigma) ∧ ¬ (arrow.t "subj num")]$\
      $((arrow.t "subj pred") = "‘pro’")$
    ],
  )
]

如果我们想要维持一致标记原则，有若干条路可走。第一，我们可以按字面理解例 (36)，假定既然没有控制项，一致特征就在语义上得到解释。这会预测在 pro-drop 结构中，一致特征总是在语义上得到解释，这是一个很强、且很可能错误的假定。#footnote[事实上，一位审稿人提供了一个来自西班牙语的反例：在非常正式的语体中，第二人称复数形式可以用于非常尊贵的受话人，而且关键的是，无论主语是用代词 vos 表达还是为空，解释都不改变：
  #ex("i")[
    西班牙语\
    #grid(columns: (auto, auto, auto, auto), column-gutter: 0.7em, row-gutter: 0.14em, align: left,
      [(Vos)], [sois], [muy], [bondadoso.],
      [you.PL], [are.2.PL], [very], [kind.M.SG],
    )\
    ‘您（单数、正式、男性）非常和善。’
  ]
] 第二，我们可以利用这样一个事实：LFG 形式体系无法忠实表达例 (32) 所表述的一致标记原则。例 (32) 说，某个特征上的一致是句法性的，“如果控制项具有这样的特征”。然而，LFG 形式体系没有提供任何办法来检查一个特征源自何处。约束方程检查某个特征是否出现在 f-描写的最小解中，而不管它源自何处。因此，我们可以把构造性方程 $(arrow.t "subj person") = 3$ 和 $(arrow.t "subj num") = "sg"$ 加到例 (36) 的可选部分中。这保留了一致标记原则的形式化，但可以说没有保留其精神，因为同一个词项同时提供了目标项特征和控制项特征。最后，我们可以设想在 pro-drop 结构中有一个（带有适当特征的）c-结构控制项，尽管这似乎与 LFG 的所有标准假定相违背。

总之，如何最好地把一致标记原则整合进 LFG 尚不清楚。更一般地说，目标项特征与控制项特征之间的对称性在 LFG 传统的一致理论中发挥着重要作用，改变这一基本设定需要大量工作。

#sec[一致与语义]

LFG 文献中关注不多的一个一般性问题是：f-结构的一致特征如何与它们（有时）编码的语义内容相关联。在标准 LFG 架构中，投射架构中发现的语言描写层级通过共描写（codescription）相关联，语言成分同时描写不同的结构，包括句法和语义。例如，单数名词的词条可能如例 (37) 所示，其中 $1(x)$ 是对所指对象的基数检验。

#ex(37)[
  #grid(columns: (auto, 1fr), column-gutter: 0.9em, align: (left + top, left + top),
    [horse],
    [
      $(arrow.t "pred") = "‘horse’"$\
      $(arrow.t "index num") = "sg"$\
      $(arrow.t "concord num") = "sg"$\
      $lambda x. "horse"^*(x) ∧ 1(x) : v ⊸ r$
    ],
  )
]

这个词条同时规定了句法的单数（以 f-结构特征的形式）和语义的单数（简化为对 $x$ 的基数检验）。在另一种所谓的“通过分析来描写”（description-by-analysis）方法（Halvorsen 1983）中，语义不与句法一同被共规定，而是从构造出的 f-结构读取。

尽管共描写是标准做法，Andrews (2008) 指出了这种方法面临的两个问题，两者都与一致有关。第一个也是最明显的问题是，在像例 (37) 这样的词条中，句法单数特征与语义单数特征之间并没有必然联系：然而除了一小类复数仅用词（pluralia tantum）之外，它们之间的联系如此紧密，以至于如果我们只是让语义读取 f-结构特征，就能更清楚地预测这种联系。据我所知，在共描写方法中还没有关于这种联系如何运作的理论，但可以设想，Dalrymple et al. (2019: Chapter 12) 所发展的形态—句法接口也许同样可以处理与语义的接口，并以有原则的方式限制映射。

根据 Andrews (2008)，共描写的第二个问题是，它产生了这样的需要：在引入某个给定特征值出现位置的各种词条中，决定哪一个才是引入语义构造子的词条。这同样与目标项特征和控制项特征之间是否对称的问题相关。Andrews 考虑了一个意大利语例子，其中可能出现 pro-drop，如例 (38)。

#ex(38)[
  意大利语\
  #grid(columns: (auto, auto), column-gutter: 1.2em, row-gutter: 0.14em, align: left,
    [(le ragazze)], [vengono],
    [the.FEM.PL girls.FEM.PL], [come.3PL],
  )\
  ‘女孩们/她们来了。’
]

如果主语出现，我们大概希望由名词引入复数意义构造子而不是由动词引入；但如果主语省略，那么大概由动词提供构造子。然而，我们已经需要确保主语的 pred 特征只被实例化一次，所以不清楚这是不是深层问题，尽管正如 Andrews 所指出的，它确实为某些特设规定打开了大门。

NP 内部一致引发更棘手的问题。正如 Belyaev et al. (2015) 所讨论的，有些语言中复数中心名词可以带两个并列的单数形容词作修饰语，如例 (39) 的俄语所示。

#ex(39)[
  俄语\
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.6em, row-gutter: 0.14em, align: left,
    [krasnyj], [i], [belyj], [flagi],
    [red.SG], [and], [white.SG], [flag.PL],
  )\
  ‘（那些）红（旗）和白（旗）’［共两面旗：一面红，一面白］
]

Belyaev et al. (2015) 把这种模式称为“消解一致”（resolving agreement）。按照他们的分析，它具有例 (40) 中的 f-结构。#footnote[这个 f-结构如何产生，详见 Belyaev et al. (2015)。简言之，形容词并列的相关规则创造两个不完整的（无 pred 的）NP，每个形容词向各自 NP 贡献其 concord 特征，包括单数。源自名词的 pred 特征是分配性的，并被复制到每个并列项中。] 注意，这一处理把 concord 视为非分配性的；根据 Belyaev et al. (2015)，concord 的分配性在不同语言之间可以有差异，甚至在特定语言的不同构式之间也可以有差异。

#ex(40)[
  #align(center)[
    #fs(
      ("concord", fs(("num", "pl"))),
      ("index", fs(("num", "pl"))),
      ("conj", "and"),
      ("", fset(
        fs(
          ("pred", "‘flag’"),
          ("concord", fs(("num", "sg"))),
          ("adj", fset(fs(("pred", "‘white’")))),
        ),
        fs(
          ("pred", "‘flag’"),
          ("concord", fs(("num", "sg"))),
          ("adj", fset(fs(("pred", "‘red’")))),
        ),
      )),
    )
  ]
]

Belyaev et al. (2015) 在他们的分析中没有给出明确的语义，但很清楚我们无论如何都必须以某种方式解释来自目标项（形容词）的一致特征。注意，该分析并未在并列项上提供 index 的 num sg 特征，而要得到它并非易事。所以在“通过分析来描写”的方法中，我们需要解释并列项的 concord 的 num sg 特征，尽管 concord 特征通常被理解为无意义的。整个名词短语的（index）num pl 特征会是多余的但无害的，就像在其他从两个单数名词形成集合的情形中一样。

在共描写方法中，我们不能直接利用例 (40) 的 f-结构中有两面单数旗这一事实。相反，看起来可能是单数形容词自身的词条会引入单数约束。解决一致的特殊短语结构规则也可能在限制形容词的数特征何时被解释方面发挥作用，以避免当形容词与例如复数仅用词一致时解释其数特征的问题。

我们无法在这里进一步详细讨论这个问题，但可以得出结论：无论以何种方式，出现在例 (39) 形容词上的形态单数特征都将不得不得到解释。尽管细节仍不清楚，这支持 LFG 中的一般对称方法。

#sec[小结]

我们已经看到，LFG 中对一致的标准处理在很大程度上依赖合一：控制项和目标项共同规定一段功能结构。因此，控制项特征和目标项特征之间具有对称性，因为两者都以平等的地位贡献语法信息。另一方面，被共同规定的那段功能结构通常只出现在控制项的句法位置上（除非假定特征共享），这解释了一致的方向性。为了解释并列以及特殊词项中的某些现象，已经证明有必要使用两个这样的位置（f-结构特征），即 index 和 concord。虽然一致现象因此是在 f-结构层面处理的，但投射架构使我们能够对其与语法结构其他方面（尤其是 c-结构和信息结构）的互动进行建模，而这对若干现象来说已经证明是必要的。

对称但不共享特征的一致理论已被证明是成功的，例如在解释一致标记的历时演变方面。然而，有些构式似乎暗示对基本框架的修改：如果允许至少对（某些）concord 一致的实例进行结构共享，那么跨小句边界的长距离一致就可以被分析为局部一致；而 Wechsler 的一致标记原则则表明目标项特征与控制项特征并不对称。另一方面，目标项特征有时作出的语义贡献似乎支持传统的对称分析。

#sec[致谢]

我感谢 Mary Dalrymple 和三位审稿人对本章早期版本提出的非常有帮助的反馈意见。

#refhead()

#refitem[Alsina, Alex & Boban Arsenijević. 2012a. The two faces of agreement. Language 88(2). 369–379. DOI: 10.1353/lan.2012.0039.]

#refitem[Alsina, Alex & Boban Arsenijević. 2012b. There is no third face of agreement. Language 88(2). 388–389. DOI: 10.1353/lan.2012.0047.]

#refitem[Alsina, Alex & Eugenio M. Vigo. 2014. Copular inversion and non-subject agreement. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 5–25. Stanford: CSLI Publications.]

#refitem[Alsina, Alex & Eugenio M. Vigo. 2017. Agreement: Interactions with case and raising. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 3–23. Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. 2008. The role of pred in LFG+Glue. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 46–67. Stanford: CSLI Publications.]

#refitem[Barlow, Michael. 1988. A situated theory of agreement. Stanford: Stanford University. (Doctoral dissertation). Reprinted by Garland Press, New York, 1992.]

#refitem[Belyaev, Oleg. 2013. Optimal agreement at m-structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 90–110. Stanford: CSLI Publications.]

#refitem[Belyaev, Oleg, Mary Dalrymple & John J. Lowe. 2015. Number mismatches in coordination. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 26–46. Stanford: CSLI Publications.]

#refitem[Blackburn, Patrick & Claire Gardent. 1995. A specification language for Lexical-Functional Grammars. In Proceedings of the 7th conference of the European chapter of the ACL (EACL 1995), 39–44. Association for Computational Linguistics. DOI: 10.3115/976973.976980.]

#refitem[Bopp, Franz. 1933 [1857]. Vergleichende Grammatik des Sanskrit, Zend, Griechischen, Lateinischen, Litthauischen, Gothischen und Deutschen. Berlin: Ferd. Dümmler’s Verlagsbuchhandlung.]

#refitem[Branigan, Phil & Marguerite Mackenzie. 2002. Altruism, A′-movement, and object agreement in Innu-aimûn. Linguistic Inquiry 33(3). 385–407. DOI: 10.1162/002438902760168545.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Bresnan, Joan & Sam A. Mchombo. 1987. Topic, pronoun, and agreement in Chicheŵa. Language 63(4). 741–782. DOI: 10.2307/415717.]

#refitem[Broadwell, George Aaron, Gregg Castellucci & Megan Knickerbocker. 2011. An optimal approach to partial agreement in Kaqchikel. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 89–109. Stanford: CSLI Publications.]

#refitem[Bruening, Benjamin. 2001. Syntax at the edge: Cross-clausal phenomena and the syntax of Passamaquoddy. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation).]

#refitem[Dalrymple, Mary & Bozhil Hristov. 2010. Agreement patterns and coordination in Lexical Functional Grammar. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 186–206. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary & Ronald M. Kaplan. 2000. Feature indeterminacy and feature resolution. Language 76. 759–798. DOI: 10.2307/417199.]

#refitem[Dalrymple, Mary, Tracy Holloway King & Louisa Sadler. 2009. Indeterminacy by underspecification. Journal of Linguistics 45. 31–68. DOI: 10.1017/s0022226708005513.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]

#refitem[Dalrymple, Mary & Irina Nikolaeva. 2011. Objects and information structure (Cambridge Studies in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511993473.]

#refitem[Halvorsen, Per-Kristian. 1983. Semantics for Lexical-Functional Grammar. Linguistic Inquiry 14. 567–615.]

#refitem[Haug, Dag & Tatiana Nikitina. 2015. Feature sharing in agreement. Natural Language & Linguistic Theory 34. 865–910. DOI: 10.1007/s11049-015-9321-9.]

#refitem[Hristov, Bozhil. 2013. Defacing agreement. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 335–355. Stanford: CSLI Publications.]

#refitem[Kathol, Andreas. 1999. Agreement and the syntax-morphology interface in HPSG. In Robert D. Levine & Georgia M. Green (eds.), Studies in contemporary phrase structure grammar, 223–274. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511554421.007.]

#refitem[King, Tracy Holloway & Mary Dalrymple. 2004. Determiner agreement and noun conjunction. Journal of Linguistics 4(1). 69–104. DOI: 10.1017/s0022226703002330.]

#refitem[Kuhn, Jonas & Louisa Sadler. 2007. Single conjunct agreement and the formal treatment of coordination in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 302–322. Stanford: CSLI Publications.]

#refitem[Polinsky, Maria & Eric Potsdam. 2001. Long-distance agreement and topic in Tsez. Natural Language & Linguistic Theory 19(3). 583–646. DOI: 10.1023/A:1010757806504.]

#refitem[Pollard, Carl & Ivan A. Sag. 1994. Head-Driven Phrase Structure Grammar. Chicago: University of Chicago Press & CSLI Publications.]

#refitem[Pollock, Jean-Yves. 1989. Verb movement, Universal Grammar, and the structure of IP. Linguistic Inquiry 20. 365–424.]

#refitem[Sadler, Louisa. 2011. Indeterminacy, complex features and underspecification. Morphology 21. 379–417.]

#refitem[Sadler, Louisa. 2016. Agreement in Archi: An LFG perspective. In Oliver Bond, Greville G. Corbett, Marina Chumakina & Dunstan Brown (eds.), Archi: Complexities of agreement in cross-theoretical perspective, 150–183. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780198747291.003.0006.]

#refitem[Sadler, Louisa. 2019. Multiple controllers in nominal modification. Argumentum 15. 617–638.]

#refitem[Toivonen, Ida. 2000. The morphosyntax of Finnish possessives. Natural Language & Linguistic Theory 18(3). 579–609. DOI: 10.1023/A:1006424127728.]

#refitem[Toivonen, Ida. 2023. Pronoun incorporation. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 563–601. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185960.]

#refitem[Wechsler, Stephen. 2011. Mixed agreement, the person feature, and the index/concord distinction. Natural Language & Linguistic Theory 29(4). 999–1031. DOI: 10.1007/s11049-011-9149-x.]

#refitem[Wechsler, Stephen & Larisa Zlatić. 2003. The many faces of agreement. Stanford: CSLI Publications.]

#refitem[Wechsler, Stephen & Larisa Zlatić. 2012. The wrong two faces. Language 88(2). 380–387. DOI: 10.1353/lan.2012.0043.]

#refitem[Welmers, William Everett. 1973. African language structures. Berkeley: University of California Press.]
