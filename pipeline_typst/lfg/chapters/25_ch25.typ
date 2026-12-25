#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// ---------------- 本章图示本地辅助 ----------------
#let ctlab(x, y, body, size: 5.8pt, fill: luma(25)) = draw.content(
  (x, -y),
  text(size: size, fill: fill, font: ("Times New Roman", "Noto Sans SC"), body),
)
#let ctedge(x1, y1, x2, y2, dashed: false) = draw.line(
  (x1, -y1), (x2, -y2),
  stroke: (paint: luma(55), thickness: 0.42pt, dash: if dashed { "dashed" } else { "solid" }),
)
#let uibox(body, stroke-color: luma(180)) = block(
  width: 100%, fill: white, stroke: 0.5pt + stroke-color, radius: 1pt, inset: 4.5pt,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.46em, spacing: 0.28em)
  #set text(size: 6.8pt, font: ("Times New Roman", "Noto Sans SC"))
  #body
]
#let uih(body, size: 7.4pt) = text(size: size, weight: "bold", fill: rgb("#1f4e79"), body)
#let ulink(body) = text(fill: rgb("#1f4e9a"), body)
#let smallfig(body, size: 6.4pt) = text(size: size, body)
#let cnode(x, y, body, fill: rgb("#fdf6dc"), stroke: luma(100), tc: luma(15), size: 5.5pt) = draw.content(
  (x, y),
  box(inset: (x: 2.2pt, y: 1.1pt), fill: fill, stroke: 0.35pt + stroke, radius: 1pt,
    text(size: size, fill: tc, font: ("Times New Roman", "Noto Sans SC"), body)),
)
#let cfunc(x, y, body, size: 5.5pt) = cnode(x, y, body, fill: rgb("#e8f2fd"), stroke: rgb("#2b6cb0"), tc: rgb("#1d4a7a"), size: size)

// 判别项表格的一行
#let disc-row(a, b, c, bold-a: false) = (
  if bold-a { text(weight: "bold", a) } else { a },
  b,
  c,
)
#let disc-table(rows) = table(
  columns: (1fr, auto, auto),
  stroke: (x, y) => if y == 0 { (bottom: 0.4pt + luma(150)) } else { none },
  inset: (x: 1pt, y: 1.5pt),
  align: (left, left, right),
  ..rows.flatten(),
)

#chap(25, [LFG 树库])
#byline[维多利亚·罗森（Victoria Rosén）]
#affil[卑尔根大学（University of Bergen）]

#abstract[
树库是经过句法标注的语料库。LFG 树库是 LFG 分析的集合，通常通过用 LFG 语法剖析语料库而创建。本章概述现有的 LFG 树库，说明它们如何创建、如何检索，以及它们对 LFG 学界和其他学界可能有什么用途。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Victoria Rosén. 2023. LFG treebanks. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1169–1206. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185992.
]

#sec[引言]

经过标注的语料库是许多语言学分支、语言研究和自然语言处理领域的重要资源。语料库标注的一种常见形式是为词语标注其词性、词元以及形态句法特征，例如数、人称、时态等。仅使用词一级的标注，会限制检索重要语法信息（例如句法构式、语法功能和谓词—论元关系）的潜力。因此，如果语料库还包含句法标注，例如短语结构和功能关系，其用处就会大大增强。经过句法标注的语料库通常称为树库（treebank）；如果它们是通过剖析创建的，也可能称为剖析语料库（parsed corpus）或剖析库（parsebank）。LFG 树库是按照 LFG 形式体系标注的树库。它们通常作为剖析库创建，即用 LFG 语法剖析一个语料库，并对剖析结果进行消歧。因此，LFG 剖析库本质上是按照某一语法得到的一组分析。LFG 剖析库在其 c-结构和 f-结构表征中编码了丰富的形态、句法和语义信息，往往比遵循其他形式体系的树库更为详细。尽管树库可能包含 f-结构（f-结构是有向图而不是树），"树库"这一术语仍然得到了牢固确立。

本章面向两类读者。第一类读者是可能希望学会使用 LFG 树库以为其研究寻找数据的语言学家。第二类读者是可能希望作为语法开发项目的一部分来构建 LFG 树库的语言学家。

LFG 树库建设的一个重要平台是位于 CLARINO 卑尔根中心（挪威卑尔根大学）的 INESS（Infrastructure for the Exploration of Syntax and Semantics，句法与语义探察基础设施）。#box[#footnote[https://clarino.uib.no/iness。INESS 是在同名项目（2010–2017）中建成的，由挪威研究理事会和卑尔根大学资助（Rosén et al. 2012, Meurer et al. 2013）。]] 下文中将更详细地介绍这一基础设施，并将在全章中用来说明 LFG 树库建设的各种可能性。

第 2 节描述如何通过用 Xerox 语言环境（Xerox Linguistic Environment）进行剖析，并用 LFG 剖析库工具（LFG Parsebanker）进一步处理，来创建 LFG 树库。第 3 节介绍 INESS 树库基础设施中的 LFG 树库。第 4 节演示如何用 INESS Search 查询 LFG 树库。最后，第 5 节描述 LFG 树库与遵循其他形式体系的树库之间进行转换的方法。

#sec[构建 LFG 树库]

#subsec[基本要求]

剖析器、已实现的语法和词库，以及高效的消歧工具，是创建剖析库的前提条件。在这方面，一套有用的工具是 Xerox 语言环境（Xerox Linguistic Environment, XLE），由帕洛阿尔托研究中心（Palo Alto Research Center）和位于格勒诺布尔的欧洲施乐研究中心（Xerox Research Centre Europe）开发。XLE 包含针对 LFG 语法的剖析器和生成器，适合小规模或大规模的语法实现（Crouch et al. 2011, Maxwell & Kaplan 1993）。关于 XLE 的详细信息，见 Forst & King 2023 [本卷]。

具有宽覆盖率的语法和词库，对于构建真实文本的大型树库以及其他应用都至关重要。然而，语法开发是一个通常从一小组规则开始、随后逐步扩展的过程。在这一开发过程中，必须不断测试语法，以检验除新规则之外所有旧规则是否仍然有效。在这一增量过程中，语料库（起初即使很小）可以作为剖析的测试集。随着语法不断扩充，可以在更大的语料库上测试并进一步改进。不过，更大的语法和词库确实会增加分析中的歧义，因此高效的消歧十分重要。

XLE-Web#box[#footnote[https://clarino.uib.no/iness/xle-web]] 是 XLE 的一个基于 Web 的实现，最初在 LOGON 和 TREPIL 项目中开发（Rosén et al. 2005, 2006）。XLE-Web 使用与 XLE 相同的剖析技术和软件，但在若干方面与原平台不同。原版 XLE 是一个独立的、集成的语法编写与调试平台，而 XLE-Web 可以通过任何现代浏览器使用。XLE-Web 没有语法编写工具，但提供了出色的消歧工具。

如上所述，随着语法不断扩充，歧义会成为相当严重的问题。因此，XLE-Web 提供辨别项消歧（discriminant disambiguation），以便在可能存在的许多备选分析中高效地选出预期分析。辨别项分析是一种识别分析之间最小差异、并让消歧通过解决这些差异而不是检查整个结构来推进的技术（Rosén et al. 2007）。图 1 给出了带辨别项的 XLE-Web 显示示例，所用的是有歧义的句子 *He saw the girl with binoculars*，#box[#footnote[在这个以及后续许多 f-结构中，选择了仅显示 pred（preds only）模式。preds only 模式只显示 pred 值以及通向这些值的属性路径。当一个完整 f-结构太大而不易阅读时，通常更偏好这种模式。]] 该句用英语 ParGram 语法剖析。#box[#footnote[该语法是在平行语法（Parallel Grammar, ParGram）项目中开发的，见第 3.6.2 节。]] 由于 PP 附着歧义，这个句子有两种可能的分析：*with binoculars* 既可以是小句的附加语，也可以是 obj 内部的附加语。

XLE 提供打包的 f-结构，而 XLE-Web 同时为 c-结构和 f-结构提供打包表征。打包表征把全部分析呈现在一个图中，并在选择点处放置索引。图 1 中间是一个打包的 c-结构，它有一个选择点，分裂成标记为 a1 和 a2 的子树。相应的选择也可以在图右侧所示的打包 f-结构中看到。尽管消歧后的 f-结构会在外层或 obj 内部二者之一带有附加语，但在打包 f-结构中两个功能都出现，并分别标记为 a1 和 a2。

#figblock(1, [带辨别项以及打包 c-结构和 f-结构的分析：*He saw the girl with binoculars*], [
  #grid(columns: (4.15cm, 8.25cm, 4.35cm), column-gutter: 0.14cm, align: top,
    // 左：辨别项
    [#smallfig(size: 5.4pt)[
      #align(center)[#uih(size: 7.2pt)[辨别项]]
      #v(0.15em)
      已选解：2 / 2
      #v(0.25em)
      #ulink[ f-结构辨别项 ] | 显示全部 ☐
      #v(0.15em)
      #grid(columns: (auto, 1fr, auto, auto), column-gutter: 0.2em, row-gutter: 0.8em,
        stroke: 0.35pt + luma(160),
        [4:17], ["'see<[],[]> ' ADJUNCT \$ 'with<[]>'"], [1], [compl (1)],
        [12:17], ["'girl' ADJUNCT \$ 'with<[]>'"], [1], [compl (1)],
      )
      #v(0.25em)
      #ulink[c-结构辨别项]
      #v(0.15em)
      #grid(columns: (auto, 1fr, auto, auto), column-gutter: 0.2em, row-gutter: 0.8em,
        stroke: 0.35pt + luma(160),
        [4], [#ulink[saw || the girl || with binoculars]], [1], [compl (1)],
        [], [VPv[fin] -> V[fin] NP PPcl], [1], [compl (1)],
        [4], [#ulink[saw || the girl with binoculars]], [1], [compl (1)],
        [], [VPv[fin] -> V[fin] NP], [1], [compl (1)],
        [8], [#ulink[the || girl]], [1], [compl (1)],
        [], [NP -> D NPadj], [1], [compl (1)],
        [8], [#ulink[the || girl with binoculars]], [1], [compl (1)],
        [], [NP -> D NPadj], [1], [compl (1)],
        [12], [#ulink[girl || with binoculars]], [1], [compl (1)],
        [], [NPadj -> NPzero PP], [1], [compl (1)],
      )
    ]],
    // 中：打包 c-结构
    [#align(center)[
      #canvas(length: 1cm, {
        let L = ctlab
        let E = ctedge
        L(4.0, 0.2, "ROOT", size: 5.8pt)
        L(2.55, 0.72, "Sadj[fin]"); L(5.0, 0.72, "PERIOD")
        L(2.55, 1.28, "S[fin]")
        L(1.2, 1.82, "NP"); L(3.35, 1.82, "VPall[fin]")
        L(1.2, 2.35, "PRON"); L(1.2, 2.9, "he", fill: rgb("#1f4e9a"))
        L(3.35, 2.35, "[1]", fill: rgb("#1a8a3a"))
        L(2.0, 2.95, "[a2]", fill: rgb("#1a8a3a")); L(5.75, 2.95, "[a1]", fill: rgb("#1a8a3a"))
        // 共享上干
        E(4.0, 0.34, 2.55, 0.58); E(4.0, 0.34, 5.0, 0.58)
        E(2.55, 0.86, 2.55, 1.15); E(5.0, 0.86, 5.0, 1.15)
        E(2.55, 1.42, 1.2, 1.68, dashed: true); E(2.55, 1.42, 3.35, 1.68)
        E(1.2, 1.96, 1.2, 2.22); E(1.2, 2.49, 1.2, 2.76)
        E(3.35, 1.96, 3.35, 2.22)
        E(3.35, 2.49, 2.0, 2.82); E(3.35, 2.49, 5.75, 2.82)
        // a2 子树
        E(2.0, 3.09, 2.0, 3.58)
        L(2.0, 3.72, "VPv[fin]")
        E(2.0, 3.86, 0.65, 4.22); E(2.0, 3.86, 2.45, 4.22, dashed: true)
        L(0.65, 4.35, "V[fin]"); L(2.45, 4.35, "NP")
        E(0.65, 4.49, 0.65, 4.86); L(0.65, 4.98, "saw", fill: rgb("#1f4e9a"))
        E(2.45, 4.49, 1.75, 4.86, dashed: true); E(2.45, 4.49, 3.15, 4.86)
        L(1.75, 4.98, "D"); L(3.15, 4.98, "NPadj")
        E(1.75, 5.12, 1.75, 5.48); L(1.75, 5.6, "the", fill: rgb("#1f4e9a"))
        E(3.15, 5.12, 2.75, 5.48); E(3.15, 5.12, 3.55, 5.48, dashed: true)
        L(2.75, 5.6, "NPzero"); L(3.62, 5.6, "PPcl")
        E(2.75, 5.74, 2.75, 6.1); L(2.75, 6.22, "N")
        E(2.75, 6.36, 2.75, 6.72); L(2.75, 6.84, "girl", fill: rgb("#1f4e9a"))
        E(3.62, 5.74, 3.62, 6.1); L(3.62, 6.22, "PP")
        E(3.62, 6.36, 3.38, 6.72); E(3.62, 6.36, 3.78, 6.72, dashed: true)
        L(3.38, 6.84, "P"); L(3.78, 6.84, "NP")
        E(3.38, 6.98, 3.38, 7.34); L(3.38, 7.46, "with", fill: rgb("#1f4e9a"))
        E(3.78, 6.98, 3.78, 7.34); L(3.78, 7.46, "NPadj")
        E(3.78, 7.6, 3.78, 7.96); L(3.78, 8.08, "NPzero")
        E(3.78, 8.22, 3.78, 8.58); L(3.78, 8.7, "N")
        E(3.78, 8.84, 3.78, 9.2); L(3.78, 9.32, "binoculars", fill: rgb("#1f4e9a"))
        // a1 子树
        E(5.75, 3.09, 5.75, 3.58)
        L(5.75, 3.72, "VPv[fin]")
        E(5.75, 3.86, 4.6, 4.22); E(5.75, 3.86, 5.75, 4.22, dashed: true); E(5.75, 3.86, 7.05, 4.22, dashed: true)
        L(4.6, 4.35, "V[fin]"); L(5.75, 4.35, "NP"); L(7.05, 4.35, "PPcl")
        E(4.6, 4.49, 4.6, 4.86); L(4.6, 4.98, "saw", fill: rgb("#1f4e9a"))
        E(5.75, 4.49, 5.2, 4.86); E(5.75, 4.49, 6.3, 4.86)
        L(5.2, 4.98, "D"); L(6.3, 4.98, "NPadj")
        E(5.2, 5.12, 5.2, 5.48); L(5.2, 5.6, "the", fill: rgb("#1f4e9a"))
        E(6.3, 5.12, 6.3, 5.48); L(6.3, 5.6, "NPzero")
        E(6.3, 5.74, 6.3, 6.1); L(6.3, 6.22, "N")
        E(6.3, 6.36, 6.3, 6.72); L(6.3, 6.84, "girl", fill: rgb("#1f4e9a"))
        E(7.05, 4.49, 7.05, 4.86); L(7.05, 4.98, "PP")
        E(7.05, 5.12, 6.75, 5.48); E(7.05, 5.12, 7.35, 5.48, dashed: true)
        L(6.75, 5.6, "P"); L(7.35, 5.6, "NP")
        E(6.75, 5.74, 6.75, 6.1); L(6.75, 6.22, "with", fill: rgb("#1f4e9a"))
        E(7.35, 5.74, 7.35, 6.1); L(7.35, 6.22, "NPadj")
        E(7.35, 6.36, 7.35, 6.72); L(7.35, 6.84, "NPzero")
        E(7.35, 6.98, 7.35, 7.34); L(7.35, 7.46, "N")
        E(7.35, 7.6, 7.35, 7.96); L(7.35, 8.08, "binoculars", fill: rgb("#1f4e9a"))
      })
      #v(0.1em)
      #text(size: 6.6pt, fill: luma(80))[c-结构]
    ]],
    // 右：打包 f-结构
    [#align(center)[
      #canvas(length: 1cm, {
        let L = ctlab
        L(0.5, 0.25, "PRED", size: 5.6pt, fill: luma(15))
        L(1.75, 0.25, "'see<[14:he], [8:girl]>'", size: 5.5pt, fill: rgb("#1f4e9a"))
        L(0.63, 0.95, "ADJUNCT", size: 5.6pt)
        L(1.22, 1.05, "a1", size: 5.2pt, fill: rgb("#1a8a3a"))
        L(1.38, 1.25, "{", size: 8pt)
        L(1.85, 1.05, "PRED", size: 5.5pt)
        L(2.95, 1.05, "'with<[3:binoculars]>'", size: 5.3pt, fill: rgb("#1f4e9a"))
        L(1.85, 1.58, "OBJ", size: 5.5pt)
        L(2.5, 1.58, "PRED", size: 5.5pt)
        L(3.2, 1.58, "'binoculars'", size: 5.3pt, fill: rgb("#1f4e9a"))
        L(4.15, 1.3, "}", size: 8pt)
        L(0.12, 1.62, "1", size: 5.1pt, fill: rgb("#c26a1b"))
        L(1.55, 1.73, "2", size: 5.1pt, fill: rgb("#c26a1b"))
        L(2.35, 1.73, "3", size: 5.1pt, fill: rgb("#c26a1b"))
        L(0.45, 2.35, "OBJ", size: 5.5pt)
        L(0.12, 3.1, "8", size: 5.1pt, fill: rgb("#c26a1b"))
        L(1.05, 2.35, "PRED", size: 5.5pt)
        L(2.0, 2.35, "'girl'", size: 5.4pt, fill: rgb("#1f4e9a"))
        L(1.05, 2.88, "SPEC", size: 5.5pt)
        L(1.85, 2.88, "DET", size: 5.5pt)
        L(2.65, 2.88, "PRED", size: 5.5pt)
        L(3.3, 2.88, "'the'", size: 5.4pt, fill: rgb("#1f4e9a"))
        L(1.72, 3.1, "12", size: 5.1pt, fill: rgb("#c26a1b"))
        L(2.55, 3.1, "13", size: 5.1pt, fill: rgb("#c26a1b"))
        L(1.05, 3.5, "ADJUNCT", size: 5.5pt)
        L(1.68, 3.58, "a2", size: 5.2pt, fill: rgb("#1a8a3a"))
        L(1.5, 3.68, "9", size: 5.1pt, fill: rgb("#c26a1b"))
        L(2.0, 3.62, "{", size: 8pt)
        L(2.38, 3.5, "a2[2]", size: 5.4pt, fill: rgb("#1a8a3a"))
        L(2.95, 3.62, "}", size: 8pt)
        L(0.45, 4.25, "SUBJ", size: 5.5pt)
        L(0.12, 4.48, "14", size: 5.1pt, fill: rgb("#c26a1b"))
        L(1.05, 4.25, "PRED", size: 5.5pt)
        L(1.65, 4.25, "'he'", size: 5.4pt, fill: rgb("#1f4e9a"))
        // 竖向括号线
        let br(x, y0, y1) = draw.line((x, y0), (x, y1), stroke: 0.55pt + luma(90))
        br(0.82, 2.12, 4.55); br(1.28, 1.1, 1.75); br(4.02, 1.1, 1.75)
        br(1.6, 2.2, 3.7); br(3.0, 2.65, 3.05)
        br(3.75, 2.65, 3.05); br(3.95, 1.65, 1.9)
        br(2.2, 3.38, 3.72); br(3.08, 3.38, 3.72)
      })
      #v(0.1em)
      #text(size: 6.6pt, fill: luma(80))[f-结构（打包）]
    ]],
  )
])

一个辨别项可以通过点击它来选择，或通过点击 compl（complement，补项）来排除。#box[#footnote[辨别项左侧的数字是锚点，当同一个词或短语在句子中出现多次时需要用到。在 c-结构辨别项中，锚点标识子串中第一个字符的位置。在 f-结构辨别项中，锚点标识投射出辨别项中 pred 值的那些词的第一个字符的位置。辨别项（或其补项）右侧的数字表示在选择该辨别项（或其补项）之后将剩余的解答数量。]] 点击某个辨别项或其补项后，它会被显示为粗体；再次点击这个粗体辨别项可以撤销选择，从而将其重置。由于图 1 中的句子只有两种分析，只要选择或排除任意一个辨别项，就可以选出预期分析。图 2 显示了点击第一个 f-结构辨别项、选择 *with binoculars* 为动词 *see* 的附加语这一分析后的效果，此时已完全消歧。尚未被选择、并且由于不再区分任何剩余分析而不再与消歧相关的辨别项不会显示。这对效率很重要，因为消歧器随后需要考虑的辨别项更少。


#figblock(2, [*He saw the girl with binoculars* 的完全消歧分析], [
  #grid(columns: (4.7cm, 5.35cm, 6.45cm), column-gutter: 0.15cm, align: top)[
    #smallfig(size: 5.4pt)[
      #align(center)[#uih(size: 7.2pt)[辨别项]]
      #v(0.15em)
      已选解：1 / 1
      #v(0.25em)
      #ulink[f-结构辨别项] | 显示全部 ☐
      #v(0.15em)
      #grid(columns: (auto, 1fr, auto, auto), column-gutter: 0.2em, stroke: 0.35pt + luma(160),
        [4:17], [#text(weight: "bold")["'see<[],[]> ' ADJUNCT \$ 'with<[]>'"]], [1], [compl (1)],
      )
      #v(0.25em)
      #ulink[c-结构辨别项]
    ]
    #align(center)[
      #canvas(length: 1cm, {
        let L = ctlab
        let E = ctedge
        L(2.45, 0.2, "ROOT", size: 5.6pt)
        L(1.55, 0.7, "Sadj[fin]", size: 5.5pt); L(3.35, 0.7, "PERIOD", size: 5.5pt)
        L(1.55, 1.22, "S[fin]", size: 5.5pt)
        L(0.68, 1.74, "NP", size: 5.5pt); L(2.2, 1.74, "VPall[fin]", size: 5.5pt)
        L(0.68, 2.26, "PRON", size: 5.5pt); L(0.68, 2.78, "he", size: 5.5pt, fill: rgb("#1f4e9a"))
        L(2.2, 2.3, "VPv[fin]", size: 5.5pt)
        L(1.25, 2.9, "V[fin]", size: 5.5pt); L(2.4, 2.9, "NP", size: 5.5pt); L(3.55, 2.9, "PPcl", size: 5.5pt)
        L(1.25, 3.5, "saw", size: 5.5pt, fill: rgb("#1f4e9a"))
        L(1.8, 3.5, "D", size: 5.5pt); L(2.75, 3.5, "NPadj", size: 5.5pt)
        L(1.8, 4.05, "the", size: 5.5pt, fill: rgb("#1f4e9a"))
        L(2.75, 4.05, "NPzero", size: 5.5pt)
        L(2.75, 4.6, "N", size: 5.5pt)
        L(2.75, 5.15, "girl", size: 5.5pt, fill: rgb("#1f4e9a"))
        L(3.55, 3.5, "PP", size: 5.5pt)
        L(3.3, 4.05, "P", size: 5.5pt); L(3.95, 4.05, "NP", size: 5.5pt)
        L(3.3, 4.6, "with", size: 5.5pt, fill: rgb("#1f4e9a"))
        L(3.95, 4.6, "NPadj", size: 5.5pt)
        L(4.05, 5.15, "NPzero", size: 5.5pt)
        L(4.05, 5.7, "N", size: 5.5pt)
        L(4.05, 6.25, "binoculars", size: 5.4pt, fill: rgb("#1f4e9a"))
        E(2.45, 0.32, 1.55, 0.58); E(2.45, 0.32, 3.35, 0.58)
        E(1.55, 0.84, 1.55, 1.1); E(3.35, 0.84, 3.35, 1.1)
        E(1.55, 1.36, 0.68, 1.62); E(1.55, 1.36, 2.2, 1.62)
        E(0.68, 1.88, 0.68, 2.14); E(0.68, 2.4, 0.68, 2.66)
        E(2.2, 1.88, 2.2, 2.16)
        E(2.2, 2.44, 1.25, 2.78); E(2.2, 2.44, 2.4, 2.78); E(2.2, 2.44, 3.55, 2.78)
        E(1.25, 3.04, 1.25, 3.38)
        E(2.4, 3.04, 1.8, 3.38); E(2.4, 3.04, 2.75, 3.38)
        E(1.8, 3.64, 1.8, 3.93)
        E(2.75, 3.64, 2.75, 3.93); E(2.75, 4.19, 2.75, 4.48); E(2.75, 4.74, 2.75, 5.03)
        E(3.55, 3.04, 3.55, 3.38)
        E(3.55, 3.64, 3.3, 3.93); E(3.55, 3.64, 3.95, 3.93)
        E(3.3, 4.19, 3.3, 4.48); E(3.95, 4.19, 3.95, 4.48)
        E(3.95, 4.74, 4.05, 5.03); E(4.05, 5.29, 4.05, 5.58); E(4.05, 5.84, 4.05, 6.13)
      })
      #v(0.1em)
      #text(size: 6.4pt, fill: luma(80))[c-结构]
    ]
    #align(center)[
      #scale(72%, reflow: true)[
        #fs(
          ("pred", "‘see〈he, girl〉’"),
          ("adjunct", fs(
            ("pred", "‘with〈binoculars〉’"),
            ("obj", fs(("pred", "‘binoculars’")))
          )),
          ("obj", fs(
            ("pred", "‘girl’"),
            ("spec", fs(("det", fs(("pred", "‘the’")))))
          )),
          ("subj", fs(("pred", "‘he’")))
        )
      ]
      #v(0.1em)
      #text(size: 6.4pt, fill: luma(80))[f-结构]
    ]
  ]
])

这一过程对于这个只有两种读法的简单例子来说似乎小题大做。然而，当一个句子中存在多重歧义时，它就很有价值了。即使歧义的组合可能产生非常大量的分析，辨别项的数量也未必增加同等多，因此辨别项分析仍然相对高效。关于 LFG 中用辨别项进行消歧的更详细介绍，可参见 Rosén et al. (2007)。

在撰写本文时，INESS 上的 XLE-Web 实例提供以下语言的 ParGram 语法的在线剖析：英语、法语、格鲁吉亚语、德语、印度尼西亚语、意大利语、马来语、挪威语、波兰语、泰米尔语、提格里尼亚语、土耳其语、乌尔都语和沃洛夫语。其中一些语法覆盖范围较广，另一些则范围较为有限。

#subsec[LFG 剖析库工具（LFG Parsebanker）]

INESS 中提供的 LFG Parsebanker 是一套用于创建和检索 LFG 树库的集成工具（Rosén et al. 2009）。它允许用 XLE 剖析器对文本进行批量剖析，并把分析存储在数据库中。所得的剖析库可以用与上文相同的方式，通过辨别项进行消歧。LFG Parsebanker 既存储分析，也存储所做的所有辨别项选择。这意味着语法和词库可以进一步发展，随后树库可以重新剖析，并至少依据已存储的辨别项选择部分地重新消歧。这种方法使同步开发语法和树库成为可能，从而逐步提高分析质量。已存储的辨别项还可以用于随机剖析排序（stochastic parseranking）。这样，更大的剖析库就可以自动消歧。

用 LFG（或其他）宽覆盖合一语法进行剖析来构建树库，有一个可能的缺点：语法不可能希望对大型语料库中所有真实出现的句子都具有完全覆盖率。不过，一些（至少部分）人工标注的传统树库旨在为每个句子指派一个分析，并采用多种方法来实现这一点。当一个句子不被语法覆盖时，标注者可以例如手动构造一个分析来“修正”问题。尽管这为树库提供了一个分析，但它提供的分析并不与某个语法一致，而且实际上不合语法的句子也可能被当作合语法句子来获得分析。相比之下，纯粹的剖析库不会求助于这种临时修补，因为它通常主要旨在测试语法的覆盖率和精确率，因此希望树库与语法保持同步。因此，LFG Parsebanker 不允许消歧者编辑自动推导出的分析，但允许他们为语法和词库开发做笔记，以解决覆盖率问题。

#sec[INESS 中的 LFG 树库]

INESS 是一个用于构建、托管和探索树库的树库基础设施。它包括上文提到的 XLE-Web 和 LFG Parsebanker。它还具有一套精巧的基础设施，用于浏览、检索和可视化，下文将予以解释。

INESS 不仅容纳 LFG 树库，也容纳基于其他框架的树库，例如 HPSG（Pollard & Sag 1994）、成分结构树库和依存树库。该基础设施使树库可以在互联网浏览器中在线获取，免去了下载树库以及查看和检索它们的软件的需要，从而大大方便了对树库的访问。由于 INESS 托管许多树库，因此有一个树库选择界面，如第 3.1 节所述。

虽然有些树库完全开放获取，但另一些需要用户身份验证和授权。树库所有者决定其树库以何种许可条款提供；由于输入文本的版权，有些树库的许可较为严格。建议采用版权所允许的最开放许可（Rosén & De Smedt 2022）。INESS 加入了 CLARIN 服务提供者联盟（Service Provider Federation, SPF），允许研究人员用自己的大学凭据登录进行身份验证，从而获得比免费开放的树库多得多的树库访问权限。CLARIN SPF 在欧洲及其他地区的许多国家都有参与机构。不属于这些机构的用户可以在 CLARIN 申请用户名和密码。#box[#footnote[CLARIN 是一个提供数据、工具和服务以支持基于语言资源的研究的数字基础设施（http://clarin.eu）。]]

INESS 托管大小不一的 LFG 树库。较大的树库 TIGER、波兰语 LFG 结构库（LFG Structure Bank for Polish）和 NorGramBank 分别将在第 3.2 节、第 3.3 节和第 3.4 节介绍。较小的树库将在第 3.5 节介绍。INESS 还托管若干带有 LFG 标注的平行树库，将在第 3.6 节介绍。Meurer et al. (2020) 更详细地描述了 INESS 界面。

#subsec[在 INESS 中选择树库]

探索树库的第一步是选择一个或多个树库。在撰写本文时，INESS 托管 4338 个树库，涵盖 1159 种语言。#box[#footnote[根据图 3，共有 1057 个树库，但这个数字包括 UD 树库的所有版本。如果只计算 Universal Dependencies 2.5 中的树库数量（200 个），则树库总数为 433。]] #box[#footnote[共有 117 个语言名称，但其中三个是挪威语、挪威语博克马尔（Norwegian Bokmål）和挪威语尼诺斯克（Norwegian Nynorsk），这里将它们计为一种语言：挪威语。挪威语博克马尔和挪威语尼诺斯克是挪威语的两种书面标准，二者在词汇上有相当大的差异，在拼写和形态上也有很多不同。大多数树库文本始终一致地使用其中一种变体，因此用户可以选择要探索哪种书面变体。不过，有些文本同时包含两种变体，例如挪威议会“Stortinget”的议事录；后者被简单归类为挪威语。]] INESS 中的树库选择页面如图 3 所示，它按语言、集合和类型对树库进行分组。

#figblock(3, [INESS 的树库选择用户界面，已选择树库类型 lfg], [
  #uibox[
    #uih(size: 9pt)[树库选择]
    #line(length: 100%, stroke: 0.5pt + luma(200))
    #text(size: 6.4pt, weight: "bold")[选择要使用的一组树库。] #ulink[?]
    #v(0.15em)
    #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.8em, align: top,
      // 语言
      [
        #uih(size: 7pt)[语言]
        #v(0.15em)
        #set text(size: 5.55pt)
        #set par(leading: 0.65em, spacing: 0.2em, justify: true)
        全部（117）：
        南非荷兰语 (0/4) · 阿卡德语 (0/4) · 阿昆苏语 (0/1) · 阿尔巴尼亚语 (0/1) · 阿姆哈拉语 (0/3) · 古希腊语（至 1453）(0/19) · 阿普里纳语 (0/1) · 阿拉伯语 (0/16) · 亚美尼亚语 (0/3) · 亚述新亚拉姆语 (0/2) · 班巴拉语 (0/3) · 巴斯克语 (0/9) · 贝贾语 (0/1) · 白俄罗斯语 (0/4) · 博杰普尔语 (0/2) · 布列塔尼语 (0/3) · 保加利亚语 (0/10) · 布里亚特语 (0/4) · 加泰罗尼亚语 (0/7) · 汉语 (0/23) · 楚科奇语 (0/1) · 教会斯拉夫语 (0/11) · 古典亚美尼亚语 (0/1) · 科普特语 (0/5) · 克罗地亚语 (0/9) · 捷克语 (0/31) · 丹麦语 (0/11) · 荷兰语 (0/16) · #strong[英语 (6/48)] · 厄尔兹亚语 (0/3) · 爱沙尼亚语 (0/12) · 法罗语 (0/5) · 芬兰语 (0/25) · 法语 (0/33) · 加利西亚语 (0/13) · #strong[格鲁吉亚语 (5/9)] · #strong[德语 (6/30)] · 哥特语 (0/9) · 瓜亚哈拉语 (0/1) · 希伯来语 (0/9) · 印地语 (0/12) · #strong[匈牙利语 (4/13)] · 冰岛语 (0/6) · #strong[印度尼西亚语 (2/15)] · 爱尔兰语 (0/10) · #strong[意大利语 (1/28)] · 日语 (0/16) · 基切语 (0/1) · 康格里语 (0/1) · 卡累利阿语 (0/2) · 哈萨克语 (0/7) · 洪苏里语 (0/1) · 科米语 (0/6) · 科米-彼尔姆语 (0/2) · 韩语 (0/10) · 拉丁语 (0/30) · 拉脱维亚语 (0/8) · 立陶宛语 (0/6) · 利维语 (0/2) · 低地德语 (0/1) · 马库拉皮语 (0/1) · 马耳他语 (0/3) · 曼克斯语 (0/1) · 马拉地语 (0/4) · 姆比亚瓜拉尼语 (0/4) · #strong[现代希腊语（1453—）(1/10)] · 莫克沙语 (0/2) · 蒙杜鲁库语 (0/1) · 纳伊尼语 (0/1) · 尼日利亚皮钦语 (0/3) · 北库尔德语 (0/4) · 北萨米语 (0/29) · #strong[挪威语 (5)] · #strong[挪威语博克马尔 (47/58)] · #strong[挪威语尼诺斯克 (10/20)] · 古英语（约 450—1100）(0/5) · 古法语（842—约 1400）(0/4) · 古诺尔斯语 (0/8) · 古俄语 (0/22) · 古突厥语 (0/1) · 波斯语 (0/10) · #strong[波兰语 (23/37)] · #strong[葡萄牙语 (1/25)] · 罗马尼亚语 (0/15) · #strong[俄语 (1/24)] · 梵语 (0/6) · 苏格兰盖尔语 (0/2) · 塞尔维亚语 (0/4) · 斯科尔特萨米语 (0/2) · 斯洛伐克语 (0/6) · 斯洛文尼亚语 (0/16) · 索纳语 (0/1) · 南黎凡特阿拉伯语 (0/1) · 西班牙语 (0/20) · 瑞典语 (0/22) · 瑞典手语 (0/5) · 瑞士德语 (0/2) · 他加禄语 (0/4) · #strong[泰米尔语 (1/10)] · 泰卢固语 (0/4) · 泰语 (0/3) · 图皮南巴语 (0/1) · #strong[土耳其语 (1/20)] · 维吾尔语 (0/6) · 乌克兰语 (0/6) · 上索布语 (0/4) · #strong[乌尔都语 (2/7)] · 乌鲁布-卡阿波尔语 (0/1) · 越南语 (0/6) · 瓦尔皮里语 (0/3) · 威尔士语 (0/2) · 西亚美尼亚语 (0/1) · 西弗里斯兰语 (0/1) · #strong[沃洛夫语 (3/5)] · 约鲁巴语 (0/3) · 粤语 (0/4) · 尤皮克语 (0/1)
      ],
      // 集合
      [
        #uih(size: 7pt)[树库集合]
        #v(0.15em)
        #set text(size: 5.55pt)
        #set par(leading: 0.65em, spacing: 0.2em, justify: true)
        全部（299）：
        Acquis (1/7) · Alpino (0/1) · BulTreeBank (0/1) · CLARIN-PL (5) · DELPH-IN (0/2) · GEGO (0/4) · GeoGram (4) · HunGram (4) · ISWOC (0/9) · JOS (0/1) · Menotec (0/8) · Mercurius (0/1) · NAOB (15) · NDT (2/4) · NorGram (58) · NorGramBank (40) · POLFIE (23) · PROIEL (0/10) · PaHC (0/2) · #strong[ParGram (11)] · #strong[ParTMA (15)] · Sami-open (0/15) · Sami-restricted (0/7) · Sofie (2/9) · #strong[TIGER (2/3)] · TOROT (0/22) · Universal Dependencies 2.5 (0/200) · Universal Dependencies 2.6 (0/202) · Universal Dependencies 2.7 (0/203) · Universal Dependencies 2.8 (0/205) · Universal Dependencies 2.9 (0/208) · Universal Dependencies 2.10 (0/212) · Universal Dependencies 2.11 (0/217) · WolGram (3) · XPar (2)
      ],
      // 类型
      [
        #uih(size: 7pt)[树库类型]
        #v(0.15em)
        #set text(size: 5.55pt)
        #set par(leading: 0.65em, spacing: 0.2em, justify: false)
        全部（4338）：\
        #strong[lfg (119)]\
        constituency (19)\
        constituency-alpino (1)\
        dependency (49)\
        dependency-cg (864)\
        dependency-tuebadz (1)\
        hpsg (2)
      ],
    )
  ]
])

集合包含若干具有共同点的树库，例如它们是在某个特定项目中开发的，或者由同一文本翻译成不同语言（包括源语言文本）的译文组成。单个树库可以属于多个集合。类型指标注类型，例如 LFG、HPSG、成分结构和依存，并包括这些类型的子类型。用户可以点击任何语言、集合或类型，对要显示哪些树库作出第一轮选择。

在图 3 中，我们可以看到点击类型 lfg 后的效果；作出这一选择后，只有拥有 LFG 树库的语言和树库集合才以粗体显示。数一数图 3 中的粗体语言，可知有 16 种语言拥有 LFG 树库。每个语言名称后面括号中的数字表示该语言有多少个树库是 LFG 树库；对英语来说，(6/48) 表示 48 个树库中有 6 个是 LFG 树库。类似地，在“树库集合”下，TIGER (2/3) 表示名为 TIGER 的集合中的三个树库有两个是 LFG 树库。

一旦用户作出第一轮选择，就会显示所有符合该选择的树库列表。选择 LFG 时，共列出 119 个树库。该列表的顶部如图 4 所示。#box[#footnote[INESS 中的树库名称以相应语言的三字母 ISO 639-3 代码开头。]] 对每个树库，这一概览显示其名称、所属集合、标注类型、规模（以句子数和词数计）、是否已为检索建立索引，以及许可类型（如有）。用户可以通过勾选树库名称左侧的复选框来选择一个或多个树库；点击某个已选树库的名称会进入该树库。首次探索某个树库时，会要求用户接受许可条件。

点击树库名称会将用户带到该树库的句子概览（Sentence Overview）页面；句子逐行列出，并附有关于其消歧状态的信息。点击某个句子会显示句子页面（Sentence page），其中展示该句的分析，包括该句出现的文本语境（前三个和后三个句子）。

#figblock(4, [选择类型 lfg 后的树库列表顶部], [
  #uibox[
    #grid(columns: (1fr, auto), align: (left, right))[
      #set text(size: 6pt)
      点击下方树库名称继续。所有选中的树库均可用于查看和检索。
      #h(1fr)
      显示树库描述　 ☐ 全选
    ]
    #v(0.15em)
    #grid(columns: (auto, 1fr, auto, auto, auto, auto, auto, auto), column-gutter: 0.35em, row-gutter: 0.65em, align: (left, left, center, center, center, center, center, center),
      text(size: 5.8pt)[已选], text(size: 5.8pt, weight: "bold")[名称], text(size: 5.8pt, weight: "bold")[集合], text(size: 5.8pt, weight: "bold")[类型], text(size: 5.8pt, weight: "bold")[句子], text(size: 5.8pt, weight: "bold")[词], text(size: 5.8pt, weight: "bold")[已索引], text(size: 5.8pt, weight: "bold")[许可],
    )
    #line(length: 100%, stroke: 0.35pt + luma(180))
    #text(size: 5.4pt)[☐ 无]
    #v(0.1em)
    #set text(size: 5.45pt)
    #set par(leading: 0.85em, spacing: 0.2em, justify: false)
    #grid(columns: (auto, 1fr, auto, auto, auto, auto, auto, auto), column-gutter: 0.35em, row-gutter: 0.65em, align: (left, left, center, center, center, center, center, center),
      [], [], [], [], [总计], [17 828 129], [252 023 248], [],
      [], text(weight: "bold")[英语 (eng)], [], [], [533], [9501], [], [],
      [☐], [eng-jrc-acquis (aligned)], [], [lfg], [94], [2188], [yes], [(Accepted)],
      [☐], [eng-pargram (aligned)], [ParGram], [lfg], [101], [658], [yes], [Ⓟ CC-BY (Accepted)],
      [☐], [eng-partma], [ParTMA], [lfg], [45], [189], [yes], [Ⓟ CC-BY (Accepted)],
      [☐], [eng-partma-rat], [ParTMA], [lfg], [10], [163], [yes], [Ⓟ CC-BY (Accepted)],
      [☐], [eng-partma-scorpion], [ParTMA], [lfg], [10], [127], [yes], [Ⓟ CC-BY (Accepted)],
      [☐], [eng-partma-tempeval3], [ParTMA], [lfg], [273], [6176], [yes], [Ⓟ CC-BY (Accepted)],
      [], text(weight: "bold")[格鲁吉亚语 (kat)], [], [], [1242], [10719], [], [],
      [☐], [kat-mrs (aligned)], [GeoGram], [lfg], [106], [374], [no], [(Accepted)],
      [☐], [kat-pargram (aligned)], [GeoGram, ParGram], [lfg], [52], [231], [yes], [Ⓟ CC-BY (Accepted)],
      [☐], [kat-partma], [ParTMA], [lfg], [34], [106], [yes], [Ⓟ CC-BY (Accepted)],
      [☐], [kat-sofie (aligned)], [Sofie, GeoGram], [lfg], [1025], [9915], [yes], [unspecified (Accepted)],
      [☐], [kat-xpar (aligned)], [XPar, GeoGram], [lfg], [25], [93], [no], [(Accepted)],
      [], text(weight: "bold")[德语 (deu)], [], [], [20278], [255589], [], [],
      [☐], [deu-pargram (aligned)], [ParGram], [lfg], [102], [644], [yes], [Ⓟ CC-BY (Accepted)],
      [☐], [deu-partma], [ParTMA], [lfg], [56], [262], [yes], [Ⓟ CC-BY (Accepted)],
      [☐], [deu-partma-manifesto], [ParTMA], [lfg], [260], [3459], [no], [Ⓟ CC-BY (Accepted)],
      [☐], [deu-radio], [], [lfg], [1418], [22952], [no], [(Accepted)],
      [☐], [deu-tiger], [TIGER], [lfg], [9221], [114136], [yes], [(Accepted)],
      [☐], [deu-tiger/subset], [TIGER], [lfg], [9221], [114136], [no], [(Accepted)],
    )
    #v(0.15em)
    #text(size: 5.5pt)[显示 1—119（共 119 个）]
  ]
])


#subsec[TIGER 树库]

德语报纸文本的原始 TIGER 树库（Brants et al. 2002, 2004）使用一种结合成分结构与依存信息的混合标注；其中一部分还用 LFG 结构进行了标注。树库的成分/依存部分是用两种不同方法构建的。一种方法是将级联概率剖析器与用 ANNOTATE 工具进行的人工标注结合起来（Brants & Plaehn 2000）。另一种方法是用德语 LFG 语法进行剖析，随后进行人工消歧；并用 XLE 的转换系统把表征转换成 TIGER 格式（Zinsmeister et al. 2002）。因此，LFG 分析最初是以实验性的方式用于构建一个更传统的树库，但现在它们本身也构成一种有用的 LFG 树库资源。

图 5 和图 6 分别显示了例 (1) 中句子的成分/依存分析和 LFG 分析。图注括号中的 URL 是 PID（持久标识符）。它们提供指向树库中分析的链接。只要所指向的树库仍然可用，这些链接就是持久的。对于有某些许可条件的树库，PID 可能只有在用户登录并接受许可后才有效。对于 LFG 树库——它们是动态的（在语法和/或词库发生更改后可以重新剖析）——PID 的持久性在于它们提供指向树库中该句子当前分析的链接。

#ex(1)[
  #grid(columns: (auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.55em, align: (left, left, left, left, left, left, left),
    [德语], [Das], [Angebot], [ist], [bereits], [groß.]
  )
  #grid(columns: (auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.55em, align: (left, left, left, left, left, left, left),
    [], [the], [offer], [is], [already], [large]
  )
  #excont[“这个报价已经很高了。”]
]

#figblock(5, [例 (1) 的 TIGER 成分/依存分析（http://hdl.handle.net/11495/D8B8-3970-851A-3\@dep138682）], [
  #align(center)[
    #canvas(length: 1cm, {
      let L = ctlab
      let E = ctedge
      let N = cnode
      let F = cfunc
      N(7.2, 0.3, "VROOT", size: 5.4pt)
      N(7.2, 1.05, "S", size: 5.4pt)
      E(7.2, 0.45, 7.2, 0.88)
      F(2.0, 1.85, "SB"); F(4.3, 1.85, "HD"); F(6.55, 1.85, "MO"); F(8.7, 1.85, "PD"); F(10.5, 1.85, ".")
      E(7.2, 1.2, 2.0, 1.68); E(7.2, 1.2, 4.3, 1.68); E(7.2, 1.2, 6.55, 1.68)
      E(7.2, 1.2, 8.7, 1.68); E(7.2, 1.2, 10.5, 1.68)
      N(2.0, 2.55, "NP", size: 5.4pt)
      E(2.0, 2.0, 2.0, 2.35)
      F(1.05, 3.25, "NK"); F(2.95, 3.25, "NK")
      E(2.0, 2.7, 1.05, 3.08); E(2.0, 2.7, 2.95, 3.08)
      // 终端词与词性
      E(1.05, 3.4, 1.05, 3.95); E(2.95, 3.4, 2.95, 3.95)
      L(1.05, 4.12, "Das", size: 6pt, fill: luma(10))
      L(2.95, 4.12, "Angebot", size: 6pt, fill: luma(10))
      L(4.3, 4.12, "ist", size: 6pt, fill: luma(10))
      L(6.55, 4.12, "bereits", size: 6pt, fill: luma(10))
      L(8.7, 4.12, "groß", size: 6pt, fill: luma(10))
      L(10.5, 4.12, ".", size: 6pt, fill: luma(10))
      L(1.05, 4.58, "der", size: 5.3pt, fill: luma(90))
      L(2.95, 4.58, "Angebot", size: 5.3pt, fill: luma(90))
      L(4.3, 4.58, "sein", size: 5.3pt, fill: luma(90))
      L(6.55, 4.58, "bereits", size: 5.3pt, fill: luma(90))
      L(8.7, 4.58, "groß", size: 5.3pt, fill: luma(90))
      L(10.5, 4.58, "$.", size: 5.3pt, fill: luma(90))
      L(1.05, 5.0, "ART", size: 5.3pt, fill: luma(90))
      L(2.95, 5.0, "NN", size: 5.3pt, fill: luma(90))
      L(4.3, 5.0, "VAFIN", size: 5.3pt, fill: luma(90))
      L(6.55, 5.0, "ADV", size: 5.3pt, fill: luma(90))
      L(8.7, 5.0, "ADJD", size: 5.3pt, fill: luma(90))
      L(1.05, 5.42, "Nom.Sg.Neut", size: 5.1pt, fill: luma(90))
      L(2.95, 5.42, "Nom.Sg.Neut", size: 5.1pt, fill: luma(90))
      L(4.3, 5.42, "3.Sg.Pres.Ind", size: 5.1pt, fill: luma(90))
      L(8.7, 5.42, "Pos", size: 5.1pt, fill: luma(90))
    })
  ]
])

#figblock(6, [例 (1) 的 TIGER LFG 分析（http://hdl.handle.net/11495/D8B8-3970-851A-3\@lfg41730）], [
  #grid(columns: (1fr, 1fr), column-gutter: 0.6em, align: (center + top, center + top))[
    #canvas(length: 1cm, {
      let L = ctlab
      let E = ctedge
      L(4.6, 0.28, "ROOT", size: 6pt)
      L(3.2, 0.95, "CProot[std]", size: 5.8pt); L(5.8, 0.95, "PERIOD", size: 5.8pt)
      L(1.3, 1.65, "DP[std]", size: 5.8pt); L(4.7, 1.65, "Cbar", size: 5.8pt); L(5.8, 1.65, ".", size: 6pt, fill: rgb("#1f4e9a"))
      L(1.3, 2.35, "DPx[std]", size: 5.8pt)
      L(0.55, 3.0, "D[std]", size: 5.8pt); L(2.05, 3.0, "NP", size: 5.8pt)
      L(2.95, 3.0, "V[cop,fin]", size: 5.8pt); L(4.35, 3.0, "ADVP[std]", size: 5.8pt); L(6.65, 3.0, "PREDP[std]", size: 5.8pt)
      L(0.55, 3.68, "▵ das", size: 5.6pt, fill: rgb("#1f4e9a")); L(2.05, 3.68, "N[comm]", size: 5.8pt)
      L(2.95, 3.68, "Vx[cop,fin]", size: 5.8pt); L(4.35, 3.68, "ADV[std]", size: 5.8pt); L(6.65, 3.68, "AP[std,-infl]", size: 5.8pt)
      L(2.95, 4.36, "ist", size: 5.8pt, fill: rgb("#1f4e9a")); L(4.35, 4.36, "bereits", size: 5.8pt, fill: rgb("#1f4e9a"))
      L(2.05, 4.36, "Angebot", size: 5.8pt, fill: rgb("#1f4e9a"))
      L(6.65, 4.36, "APx[std,-infl]", size: 5.8pt)
      L(6.65, 5.04, "A[-infl]", size: 5.8pt)
      L(6.65, 5.72, "groß", size: 5.8pt, fill: rgb("#1f4e9a"))
      E(4.6, 0.42, 3.2, 0.8); E(4.6, 0.42, 5.8, 0.8)
      E(3.2, 1.1, 1.3, 1.5, dashed: true); E(3.2, 1.1, 4.7, 1.5, dashed: true)
      E(5.8, 1.1, 5.8, 1.5); E(5.8, 1.8, 5.8, 1.95)
      E(1.3, 1.8, 1.3, 2.18)
      E(1.3, 2.5, 1.3, 2.8)
      E(1.3, 2.5, 0.55, 2.8); E(1.3, 2.5, 2.05, 2.8)
      E(0.55, 3.14, 0.55, 3.52); E(2.05, 3.14, 2.05, 3.52)
      E(4.7, 1.8, 2.95, 2.8); E(4.7, 1.8, 4.35, 2.8, dashed: true); E(4.7, 1.8, 6.65, 2.8, dashed: true)
      E(2.95, 3.14, 2.95, 3.52); E(4.35, 3.14, 4.35, 3.52); E(6.65, 3.14, 6.65, 3.52)
      E(2.95, 3.82, 2.95, 4.2); E(4.35, 3.82, 4.35, 4.2); E(2.05, 3.82, 2.05, 4.2)
      E(6.65, 3.82, 6.65, 4.2); E(6.65, 4.5, 6.65, 4.88); E(6.65, 5.18, 6.65, 5.56)
    })
    #scale(64%, reflow: true)[
      #fs(
        ("pred", "‘sein〈[15:groß][7:Angebot]〉’"),
        ("topic", fs(
          ("pred", "‘Angebot’"),
          ("spec", fs(("det", fs(("pred", "‘die’"), ("det-type", "def"))))),
          ("ntype", fs(("nsem", fs(("common", "mass"))), ("nsyn", "common"))),
          ("pers", "3, num sg, gend neut, case nom"),
        )),
        ("tns-asp", fs(("tense", "pres, mood indicative"))),
        ("adjunct", fset(fs(("pred", "‘bereits’"), ("adv-type", "unspec")))),
        ("xcomp-pred", fs(
          ("pred", "‘groß〈[7:Angebot]〉’"),
          ("subj", "[7]"),
          ("xcomp-type", "copular, degree positive, deg-dim pos, atype predicative"),
        )),
        ("subj", "[7]"),
        ("vtype", "copular, stmt-type decl, passive −, clause-type decl"),
      )
    ]
  ]
])

#subsec[波兰语 LFG 结构库]

波兰语 LFG 结构库（LFG Structure Bank for Polish）是通过用 POLFIE 语法剖析一个语料库而构建的（Patejuk & Przepiórkowski 2012, 2014）。该语法是通过复用为另一个波兰语剖析器 Świgra 编写的上下文无关语法规则，并添加用于构建 f-结构的标注而创建的。树库所用的语料库是波兰国家语料库（National Corpus of Polish）#box[#footnote[http://nkjp.pl/index.php?page=0&lang=1]] 中经过人工标注的百万词子语料库，也就是先前标注的 Składnica 树库所用的同一子语料库。#box[#footnote[http://zil.ipipan.waw.pl/Składnica]]

在 INESS 中，由 POLFIE 语法创建的树库都归在一个大型集合中，该集合也称为 POLFIE。这个集合既包括波兰语 LFG 结构库，也包括其他树库。POLFIE 集合的规模为 179,994 个句子、2,022,026 个词。POLFIE 中的一些子树库也属于其他集合：CLARIN-PL、ParGram 和 ParTMA。

图 7 给出了 POLFIE 树库中例 (2) 句子的样本 c-结构和 f-结构。

#ex(2)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, align: (left, left, left, left, left),
    [波兰语], [Drzewo], [zostało], [ścięte], [wczoraj.]
  )
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, align: (left, left, left, left, left),
    [], [tree.nom.sg.n], [get.3sg.n], [cut.nom.sg.n], [yesterday]
  )
  #excont[“这棵树昨天被砍倒了。”]
]

#figblock(7, [例 (2) 波兰语句子的 c-结构和 f-结构（http://hdl.handle.net/11495/D8B8-3970-851A-3\@lfg1411740）], [
  #grid(columns: (1fr, 1fr), column-gutter: 0.8em, align: (center + top, center + top))[
    #canvas(length: 1cm, {
      let L = ctlab
      let E = ctedge
      L(2.0, 0.25, "ROOT", size: 5.8pt)
      L(1.25, 0.85, "S", size: 5.8pt); L(2.85, 0.85, "PERIOD", size: 5.8pt)
      L(1.25, 1.45, "IP", size: 5.8pt); L(2.95, 1.45, ".", size: 6pt, fill: rgb("#1f4e9a"))
      L(0.45, 2.15, "ARG", size: 5.8pt); L(2.05, 2.15, "Ibar", size: 5.8pt)
      L(0.45, 2.85, "NP", size: 5.8pt); L(1.55, 2.85, "I", size: 5.8pt); L(2.85, 2.85, "ARG", size: 5.8pt)
      L(0.45, 3.45, "N", size: 5.8pt); L(1.55, 3.45, "ILEX", size: 5.8pt); L(2.85, 3.45, "AP", size: 5.8pt)
      L(0.45, 4.05, "SUBST", size: 5.8pt); L(1.55, 4.05, "PRAET", size: 5.8pt); L(2.15, 4.05, "A", size: 5.8pt); L(3.25, 4.05, "ADVP", size: 5.8pt)
      L(0.45, 4.7, "Drzewo", size: 5.7pt, fill: rgb("#1f4e9a")); L(1.55, 4.7, "zostało", size: 5.7pt, fill: rgb("#1f4e9a"))
      L(2.15, 4.7, "PPAS", size: 5.8pt); L(3.25, 4.7, "ADV", size: 5.8pt)
      L(2.15, 5.35, "ścięte", size: 5.7pt, fill: rgb("#1f4e9a")); L(3.25, 5.35, "wczoraj", size: 5.7pt, fill: rgb("#1f4e9a"))
      E(2.0, 0.4, 1.25, 0.7); E(2.0, 0.4, 2.85, 0.7)
      E(1.25, 1.0, 1.25, 1.3); E(2.85, 1.0, 2.85, 1.3)
      E(1.25, 1.6, 0.45, 2.0); E(1.25, 1.6, 2.05, 2.0)
      E(0.45, 2.3, 0.45, 2.7, dashed: true)
      E(2.05, 2.3, 1.55, 2.7); E(2.05, 2.3, 2.85, 2.7)
      E(0.45, 3.0, 0.45, 3.3); E(1.55, 3.0, 1.55, 3.3); E(2.85, 3.0, 2.85, 3.3, dashed: true)
      E(0.45, 3.6, 0.45, 3.9); E(1.55, 3.6, 1.55, 3.9); E(2.85, 3.6, 2.15, 3.9); E(2.85, 3.6, 3.25, 3.9, dashed: true)
      E(0.45, 4.2, 0.45, 4.55); E(1.55, 4.2, 1.55, 4.55); E(2.15, 4.2, 2.15, 4.55); E(3.25, 4.2, 3.25, 4.55)
      E(2.15, 4.85, 2.15, 5.2); E(3.25, 4.85, 3.25, 5.2)
    })
    #scale(64%, reflow: true)[
      #fs(
        ("pred", "‘zostać〈[78:ściąć][22:drzewo]〉’"),
        ("tns-asp", fs(("tense", "past, mood indicative, aspect perf"))),
        ("xcomp-pred", fs(
          ("pred", "‘ściąć〈NULL, [22:drzewo]〉’"),
          ("tns-asp", fs(("aspect", "perf"))),
          ("adjunct", fset(fs(("pred", "‘wczoraj’")))),
          ("subj", fs(
            ("pred", "‘drzewo’"),
            ("ntype", fs(("nsem", fs(("common", "count"))), ("nsyn", "common"))),
            ("num", "sg, gend n, case nom, pers 3"),
          )),
          ("passive", "+, num sg, gend n, case nom"),
        )),
        ("subj", "[22]"),
      )
    ]
  ]
])


在 c-结构中，我们看到一些熟悉的范畴，如 A、ADV、ADVP、NP、N、I、Ibar 等，但也有一些我们可能无法立即辨认的范畴，如 ILEX、PRAET 和 PPAS。f-结构中的一些术语也可能不熟悉，例如 ntype、nsem 和 nsyn。#box[#footnote[这些 f-结构属性也出现在图 6 中，它们说明了 ParGram 语法在 f-结构层面上所达到的平行性；见第 3.6.2 节。]] 树库文档理想上应由树库创建者提供，以帮助用户探索树库；遗憾的是，INESS 缺少许多树库的文档。

每个树库所有已索引属性的概览可在“树库详情（Treebank Details）”页面上找到。已索引属性是树库标注中可用于检索的所有标签。对于 LFG 树库，这些属性包括 cat（category，范畴）和 edge（特征或属性，用更标准的 LFG 术语说）。该页面顶部的截图如图 8 所示。

#figblock(8, [POLFIE 的树库详情], [
  #uibox[
    #grid(columns: (auto, 1fr), column-gutter: 0.8em, align: (left + top, left + top))[
      #uih(size: 8pt)[树库详情]
      #v(0.1em)
      #set text(size: 6.2pt)
      #grid(columns: (auto, 1fr), column-gutter: 0.6em, row-gutter: 0.18em,
        [名称：], [pol-polfie], [语言：], [波兰语], [集合：], [POLFIE], [类型：], [lfg], [规模：], [179 994 个句子，2 022 026 个词], [已索引：], [是], [许可：], [CC-BY]
      )
      #v(0.2em)
      #grid(columns: (auto, auto, 1fr), column-gutter: 0.7em,
        uih(size: 6.8pt)[搜索], [ ], [], [索引属性], [], []
      )
      #v(0.1em)
      #grid(columns: (auto, 1fr), column-gutter: 1.2em, row-gutter: 0.25em,
        [#ulink[cat]], [范畴标签], [#ulink[edge]], [f-结构属性/特征]
      )
    ]
  ]
])

点击“索引属性”下的 cat 和 edge 会产生图 9 中的列表。这些列表按频率排序显示；我们看到，例如，范畴 NP 在这个由 100 个句子组成的子语料库（pol-pargram）中出现了 236 次。

#figblock(9, [POLFIE 中 cat 和 edge 属性的取值], [
  #grid(columns: (1fr, 1fr), column-gutter: 1.0em, align: (left + top, left + top))[
    #uibox[
      #text(size: 7.2pt)[#text(weight: "bold", size: 9pt)[cat]，不同取值：57]
      #v(0.15em)
      本表显示该属性的全部取值及其在语料库中的计数。
      #v(0.15em)
      排序　● 按频率　○ 按字母
      #line(length: 100%, stroke: 0.4pt + luma(180))
      #grid(columns: (auto, auto, auto, auto), column-gutter: 0.6em, row-gutter: 0.65em,
        ..(
          (("236","NP"),("201","N"),("199","SUBST"),("156","IP"),("115","ARG"),("103","S"),("98","--"),("86","ROOT"),("83","PERIOD"),("63","I"),("63","ILEX"),("58","Ibar"),("56","AP"),("56","PRAET"),("54","A"),("47","ADJ"),("40","AP-SURROUND-OR-NONE"),("39","FIN"),("37","COMMA"),("28","NEG"),("24","PP"),("23","P"),("23","PREP"),("15","CP"),("15","CPbare"),("10","COMP"),("7","PRON-TYPE"),("7","PSUBST"),("7","IMPT"),("7","XPsem"),("6","INF"),("5","MOD"),("5","PPAS"),("5","ADVP"),("5","RM"),("4","QUB"),("4","XPExtr"),("4","A-TYPE"),("4","PADJ"),("4","NUMP"),("4","NUMbare"),("4","NUM"),("3","INT-MARK"),("3","ADV"),("3","PRON"),("3","PPRON3"),("2","SIEBIE"),("2","PACT"),("2","MODPART"),("2","PADV"),("2","XP_FOCUS"),("2","FM"),("2","CNEG"),("2","CONJ"),("1","IMPS"),("1","PCON"))
        ).flatten()
      )
    ]
    #uibox[
      #text(size: 7.2pt)[#text(weight: "bold", size: 9pt)[edge]，不同取值：53]
      #v(0.15em)
      本表显示该属性的全部取值及其在语料库中的计数。
      #v(0.15em)
      排序　● 按频率　○ 按字母
      #line(length: 100%, stroke: 0.4pt + luma(180))
      #grid(columns: (auto, auto, auto, auto), column-gutter: 0.6em, row-gutter: 0.65em,
        ..(
          (("587","-"),("422","PRED"),("326","CHECK"),("326","_CAT"),("287","CASE"),("285","NUM"),("279","GEND"),("226","PERS"),("206","NTYPE"),("206","NSYN"),("206","NSEM"),("206","COMMON"),("132","SUBJ"),("117","TNS-ASP"),("117","ASPECT"),("103","TENSE"),("103","MOOD"),("98","_TOP"),("75","$"),("72","OBJ"),("55","ADJUNCT"),("54","DEGREE"),("51","ATYPE"),("36","PASSIVE"),("28","NEG"),("23","PTYPE"),("20","POSS"),("19","XCOMP-PRED"),("14","_VOC"),("13","CLAUSE-TYPE"),("12","TYPE"),("11","COMP"),("10","_PREDICATIVE"),("10","COMP-FORM"),("8","PFORM"),("8","OBL-STR"),("7","OBJ-TH"),("6","OBL"),("5","REFLEXIVE"),("5","_RQR"),("5","XCOMP"),("4","OBL-LOCAT"),("4","ACM"),("2","OBL-COMPAR"),("2","UDF"),("2","NEG-CONST"),("2","COORD-FORM"),("1","OBL-AG"),("1","XADJUNCT"),("1","OBL-PERL"),("1","OBL-MOD"),("1","OBL-ADL"))
        ).flatten()
      )
    ]
  ]
])

#subsec[NorGramBank：一个挪威语 LFG 剖析库]

INESS 项目有双重目标：构建一个树库基础设施，以及构建第一个大型挪威语树库。后一努力的成果是树库集合 NorGram，它由 1500 万个句子（2.15 亿个词）组成，是 INESS 中可用的最大的 LFG 树库。它是用同名的语法 NorGram 剖析的，这是一个在 LOGON、TREPIL 和 INESS 项目中开发的宽覆盖 LFG 语法。人们构建了该语法的若干版本并用于剖析库建设，包括带 c-结构剪枝的版本（Cahill et al. 2008）。一些材料通过辨别项进行了人工消歧，但剖析库的大部分是通过基于已存储辨别项的随机剖析排序自动消歧的。

集合 NorGramBank（Dyvik et al. 2016）由 NorGram 集合中剖析过的文本的一个子集组成。NorGramBank 有超过 1.6 亿个词，包含多种文本类型；虽然也收录了一些报纸文本，但更偏好经过编辑的小说和非小说文本，因为它们的语言质量更高、错误更少。句子中的任何错误，无论是排印、正字法还是语法错误，都会导致剖析时找不到预期分析。一些 NorGram 文本因源文本中有大量 OCR 错误而被排除在 NorGramBank 之外。

语料库的文本选择部分取决于可获得的资源。已出版文本是树库和其他语料库的宝贵来源，但必须考虑版权限制。因此，在开始处理文本之前，与权利持有人解决许可问题至关重要。就 NorGram 而言，一些文本是通过挪威国家图书馆获得的。其中一些文本的版权已经到期。对于较新的文本，则从政府获得了附带某些限制的特别使用许可。每个语料库都必须提供元数据，包括来源和使用条件等信息。

用 NorGram 剖析的挪威语树库已被证明对词典编纂有用（见第 4.4 节）。一些 NorGram 树库是专门为 NAOB 添加的；NAOB 是挪威语言与文学学院的一个词典项目，旨在构建一部大型挪威语博克马尔词典。在 INESS 中，名为 NAOB 的集合由 15 个树库组成，总计超过 1100 万个句子（1.61 亿个词）。

图 10、图 11、图 14、图 15 和图 18 中所示的挪威语示例分析均来自 NorGram 树库。

#subsec[用于语法开发的小型树库]

INESS 中的大多数小型 LFG 树库是在各种项目中使用的测试集。GeoGram、HunGram 和 WolGram 是分别用于开发格鲁吉亚语（Meurer 2009）、匈牙利语（Laczkó et al. 2013, Laczkó 2014）和沃洛夫语（Dione 2014, 2019）XLE 语法的测试集集合。其中一些测试集是平行树库的一部分（见第 3.6 节）。这些集合中的其他树库可能只对其创建者可用，因为它们仍在开发中，尚未达到可对其他研究人员有用的阶段。树库开发者决定他们是否希望将自己的树库公开。

#subsec[带 LFG 标注的平行树库]

平行树库是一组单语树库的集合，它们在句子层面上彼此对齐，有时还在短语和/或词层面上对齐。最常见的平行树库类型涉及一个或多个与源文本对齐的译文，但平行树库也可以包含对同一文本的不同标注，例如一种是成分结构标注，另一种是依存标注。

用户可以在“树库选择”页面上选择“仅显示平行树库”（Show only Parallel Treebanks），并从随后以粗体显示的集合中选择一个集合，从而选择对齐的平行树库。然后按通常方式选择要查看的树库之一：点击树库名称旁边的复选框，随后点击树库名称。在句子概览页面上，点击“树库详情”可提供哪些其他树库与之对齐的概览。选择其中一个树库将开始显示所选两种语言的平行分析。

以下各小节将介绍 XPAR 项目（第 3.6.1 节）、平行语法项目中开发的树库（第 3.6.2 节），以及包含 LFG 分析的其他平行树库（第 3.6.3 节）。

#subsubsec[XPAR 项目]

语言多样性与平行语法（Language Diversity and Parallel Grammars, XPAR）是一个试点项目，旨在确定：为类型学上多样的语言开发平行深层语法，能在多大程度上支持自动推导这些语言的高质量平行树库（Dyvik et al. 2009）。该项目开发了短语对齐的原则，以及从人工对齐的 f-结构自动对齐 c-结构的方法。

在开发对齐工具时，使用了一个由翻译等价格鲁吉亚语句子和挪威语句子组成的小型平行测试集。例 (3) 提供了对齐句子的示例，其句子对齐的分析如图 10 所示。

#ex(3)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, align: (left, left, left, left, left),
    [a. 格鲁吉亚语], [gia-s], [uqvars], [eka.], []
  )
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, align: (left, left, left, left, left),
    [], [Gia-dat], [loves], [Eka.nom], []
  )
  #excont[“吉娅爱埃卡。”]
  #v(0.2em)
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.55em, align: (left, left, left, left),
    [b. 挪威语], [Jon], [elsker], [Maria.]
  )
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.55em, align: (left, left, left, left),
    [], [Jon], [loves], [Maria]
  )
  #excont[“约恩爱玛丽亚。”]
]

#figblock(10, [例 (3) 中格鲁吉亚语句子（http://hdl.handle.net/11495/D8B8-3970-851A-3\@lfg51519）和挪威语句子（http://hdl.handle.net/11495/D8B8-3970-851A-3\@lfg60949）的句子对齐 c-结构和 f-结构], [
  #grid(columns: (1fr, 1fr), column-gutter: 0.5em, align: (center + top, center + top))[
    #canvas(length: 1cm, {
      let L = ctlab
      let E = ctedge
      L(1.75, 0.25, "ROOT", size: 5.5pt)
      L(0.9, 0.8, "IPfoc[main,-]", size: 5.3pt); L(2.85, 0.8, "PERIOD", size: 5.5pt)
      L(0.75, 1.45, "PROPP", size: 5.5pt); L(1.95, 1.45, "Ibar[main,-]", size: 5.3pt)
      L(0.75, 2.05, "PROP", size: 5.5pt)
      L(0.75, 2.65, "gia-s", size: 5.5pt, fill: rgb("#1f4e9a"))
      L(1.35, 2.05, "I[main,-]", size: 5.3pt); L(2.65, 2.05, "S", size: 5.5pt)
      L(1.35, 2.65, "V", size: 5.5pt)
      L(1.35, 3.25, "uqvars", size: 5.5pt, fill: rgb("#1f4e9a"))
      L(2.65, 2.65, "PROPP", size: 5.5pt)
      L(2.65, 3.25, "PROP", size: 5.5pt)
      L(2.65, 3.85, "eka", size: 5.5pt, fill: rgb("#1f4e9a"))
      E(1.75, 0.4, 0.9, 0.65); E(1.75, 0.4, 2.85, 0.65)
      E(0.9, 0.95, 0.75, 1.3, dashed: true); E(0.9, 0.95, 1.95, 1.3)
      E(2.85, 0.95, 2.85, 1.15)
      E(0.75, 1.6, 0.75, 1.9)
      E(0.75, 2.2, 0.75, 2.5)
      E(1.95, 1.6, 1.35, 1.9); E(1.95, 1.6, 2.65, 1.9, dashed: true)
      E(1.35, 2.2, 1.35, 2.5)
      E(1.35, 2.8, 1.35, 3.1)
      E(2.65, 2.2, 2.65, 2.5)
      E(2.65, 2.8, 2.65, 3.1)
    })
    #canvas(length: 1cm, {
      let L = ctlab
      let E = ctedge
      L(1.85, 0.25, "ROOT", size: 5.5pt)
      L(1.05, 0.8, "IP", size: 5.5pt); L(2.95, 0.8, "PERIOD", size: 5.5pt)
      L(0.9, 1.45, "PROPP", size: 5.5pt); L(2.1, 1.45, "I'", size: 5.5pt)
      L(0.9, 2.05, "PROP", size: 5.5pt)
      L(0.9, 2.65, "Jon", size: 5.5pt, fill: rgb("#1f4e9a"))
      L(1.5, 2.05, "Vfin", size: 5.5pt); L(2.75, 2.05, "S", size: 5.5pt)
      L(1.5, 2.65, "elsker", size: 5.5pt, fill: rgb("#1f4e9a"))
      L(2.75, 2.65, "VPmain", size: 5.5pt)
      L(2.75, 3.25, "PROPP", size: 5.5pt)
      L(2.75, 3.85, "PROP", size: 5.5pt)
      L(2.75, 4.45, "Maria", size: 5.5pt, fill: rgb("#1f4e9a"))
      E(1.85, 0.4, 1.05, 0.65); E(1.85, 0.4, 2.95, 0.65)
      E(1.05, 0.95, 0.9, 1.3, dashed: true); E(1.05, 0.95, 2.1, 1.3)
      E(2.95, 0.95, 2.95, 1.15)
      E(0.9, 1.6, 0.9, 1.9); E(0.9, 2.2, 0.9, 2.5)
      E(2.1, 1.6, 1.5, 1.9); E(2.1, 1.6, 2.75, 1.9)
      E(1.5, 2.2, 1.5, 2.5)
      E(2.75, 2.2, 2.75, 2.5); E(2.75, 2.8, 2.75, 3.1); E(2.75, 3.4, 2.75, 3.7); E(2.75, 4.0, 2.75, 4.3)
    })
  ]
  #v(0.2em)
  #grid(columns: (1fr, 1fr), column-gutter: 1em, align: (center + top, center + top))[
    #scale(70%, reflow: true)[
      #fs(
        ("pred", "‘love〈[7:eka], [3:gia]〉’"),
        ("obj", fs(("pred", "‘Eka’"), ("pers", "3, num sg, case nom"))),
        ("subj", fs(("pred", "‘Gia’"), ("pers", "3, num sg, case dat"))),
      )
    ]
    #scale(70%, reflow: true)[
      #fs(
        ("pred", "‘love〈[2:Maria], [21:Jon]〉’"),
        ("obj", fs(("pred", "‘Maria’"), ("pers", "3, num sg, case acc"))),
        ("subj", fs(("pred", "‘Jon’"), ("pers", "3, num sg, case nom"))),
      )
    ]
  ]
])

f-结构根据谓词—论元结构层面的翻译对应关系进行人工对齐。如果子 f-结构的谓词彼此之间处于翻译关系，它们就相互对应。对齐是通过将一个 f-结构的索引拖到另一个 f-结构对应的索引上来完成的。例如，在图 10 中，可以把格鲁吉亚语 f-结构中 obj 索引 7 拖到挪威语 f-结构中的 obj 索引 2 上。这会得到形如 #box[$n -> m$] 的索引，其中 #box[$n$] 是该 f-结构的原始索引，#box[$m$] 是与之对齐的 f-结构的原始索引。图 11 显示了对 f-结构进行这种人工对齐的结果，其中 obj、subj 和主 pred 的索引已经对齐。一旦 f-结构对齐，LFG Parsebanker 就会自动对齐 c-结构中相应的节点，如图中绿色曲线所示。例如，我们看到，f-结构中的 obj 对齐导致 c-结构中支配 *Eka* 和 *Maria* 的 PROPP 节点被对齐。

#figblock(11, [例 (3) 中格鲁吉亚语和挪威语句子的词与短语对齐 c-结构和 f-结构], [
  // 复用图 10 的树布局：这里用简化节点加绿色对齐曲线呈现
  #grid(columns: (1fr, 1fr), column-gutter: 0.5em, align: (center + top, center + top))[
    #canvas(length: 1cm, {
      let L = ctlab
      let E = ctedge
      L(1.75, 0.25, "ROOT", size: 5.5pt); L(0.9, 0.8, "IPfoc[main,-]", size: 5.2pt); L(2.85, 0.8, "PERIOD", size: 5.5pt)
      L(0.75, 1.45, "PROPP", size: 5.5pt); L(1.95, 1.45, "Ibar[main,-]", size: 5.2pt)
      L(0.75, 2.05, "PROP", size: 5.5pt); L(0.75, 2.65, "gia-s", size: 5.5pt, fill: rgb("#1f4e9a"))
      L(1.35, 2.05, "I[main,-]", size: 5.2pt); L(2.65, 2.05, "S", size: 5.5pt)
      L(1.35, 2.65, "V", size: 5.5pt); L(1.35, 3.25, "uqvars", size: 5.5pt, fill: rgb("#1f4e9a"))
      L(2.65, 2.65, "PROPP", size: 5.5pt); L(2.65, 3.25, "PROP", size: 5.5pt); L(2.65, 3.85, "eka", size: 5.5pt, fill: rgb("#1f4e9a"))
      E(1.75, 0.4, 0.9, 0.65); E(1.75, 0.4, 2.85, 0.65); E(0.9, 0.95, 0.75, 1.3, dashed: true); E(0.9, 0.95, 1.95, 1.3)
      E(0.75, 1.6, 0.75, 1.9); E(0.75, 2.2, 0.75, 2.5); E(1.95, 1.6, 1.35, 1.9); E(1.95, 1.6, 2.65, 1.9, dashed: true)
      E(1.35, 2.2, 1.35, 2.5); E(1.35, 2.8, 1.35, 3.1); E(2.65, 2.2, 2.65, 2.5); E(2.65, 2.8, 2.65, 3.1)
    })
    #canvas(length: 1cm, {
      let L = ctlab
      let E = ctedge
      L(1.85, 0.25, "ROOT", size: 5.5pt); L(1.05, 0.8, "IP", size: 5.5pt); L(2.95, 0.8, "PERIOD", size: 5.5pt)
      L(0.9, 1.45, "PROPP", size: 5.5pt); L(2.1, 1.45, "I'", size: 5.5pt)
      L(0.9, 2.05, "PROP", size: 5.5pt); L(0.9, 2.65, "Jon", size: 5.5pt, fill: rgb("#1f4e9a"))
      L(1.5, 2.05, "Vfin", size: 5.5pt); L(2.75, 2.05, "S", size: 5.5pt); L(1.5, 2.65, "elsker", size: 5.5pt, fill: rgb("#1f4e9a"))
      L(2.75, 2.65, "VPmain", size: 5.5pt); L(2.75, 3.25, "PROPP", size: 5.5pt); L(2.75, 3.85, "PROP", size: 5.5pt); L(2.75, 4.45, "Maria", size: 5.5pt, fill: rgb("#1f4e9a"))
      E(1.85, 0.4, 1.05, 0.65); E(1.85, 0.4, 2.95, 0.65); E(1.05, 0.95, 0.9, 1.3, dashed: true); E(1.05, 0.95, 2.1, 1.3)
      E(0.9, 1.6, 0.9, 1.9); E(0.9, 2.2, 0.9, 2.5); E(2.1, 1.6, 1.5, 1.9); E(2.1, 1.6, 2.75, 1.9)
      E(1.5, 2.2, 1.5, 2.5); E(2.75, 2.2, 2.75, 2.5); E(2.75, 2.8, 2.75, 3.1); E(2.75, 3.4, 2.75, 3.7); E(2.75, 4.0, 2.75, 4.3)
    })
  ]
  #v(0.25em)
  #grid(columns: (1fr, 1fr), column-gutter: 1em, align: (center + top, center + top))[
    #scale(68%, reflow: true)[
      #fs(
        ("pred", "‘love〈[7→2:eka], [3→21:gia]〉’"),
        ("obj", "[7→2] " + fs(("pred", "‘Eka’"))),
        ("subj", "[3→21] " + fs(("pred", "‘Gia’"))),
      )
    ]
    #scale(68%, reflow: true)[
      #fs(
        ("pred", "‘love〈[21→3:Maria], [2→7:Jon]〉’"),
        ("obj", "[21→3] " + fs(("pred", "‘Maria’"))),
        ("subj", "[2→7] " + fs(("pred", "‘Jon’"))),
      )
    ]
  ]
])


#subsubsec[平行语法项目（ParGram）的树库]

平行语法项目（Parallel Grammar Project, ParGram）是一项国际合作努力，旨在开发用 XLE 实现的平行 LFG 语法（Butt et al. 1999, 2002）。项目最初涉及三种语言：英语、法语和德语；后来，其他语言也加入进来，包括格鲁吉亚语、匈牙利语、印度尼西亚语、日语、挪威语、波兰语、泰米尔语、土耳其语、乌尔都语和沃洛夫语等。ParGram 项目的主要重点是在 f-结构层面发展和维护有语言学理据的平行性。一些 ParGram 参与者还参与了 ParSem 项目；该项目致力于在 ParGram 句法结构的基础上开发语义结构，大多数 ParSem 系统使用 XLE 的转换系统。

ParGram 创建了两个平行树库，以支持开发平行 LFG 语法的目标。这些树库由涵盖各种句法构式的测试集组成。先就英语句子达成一致，然后把它们翻译成项目中的其他语言。第一组 50 个句子包括陈述句、疑问句、祈使句、及物性、被动、非宾格以及带次范畴化的陈述句等构式（Sulger et al. 2013）。这些句子收录在 INESS 的 ParGram 集合中。另一组关注时态、语气和体的句子构成 ParTMA 集合。图 12 显示了例 (4) 中英语和德语句子的词与短语对齐 c-结构和 f-结构。

#ex(4)[
  #grid(columns: (auto, auto), column-gutter: 0.6em, align: (left, left),
    [a. 英语], [What did the farmer see?]
  )
  #v(0.15em)
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, align: (left, left, left, left, left),
    [b. 德语], [Was], [sah], [der], [Bauer?]
  )
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, align: (left, left, left, left, left),
    [], [what], [saw], [the], [farmer]
  )
  #excont[“农夫看见了什么？”]
]

#figblock(12, [例 (4) 中英语（http://hdl.handle.net/11495/D8B8-3970-851A-3\@lfg423651）和德语（http://hdl.handle.net/11495/D8B8-3970-851A-3\@lfg444239）句子的词与短语对齐 c-结构和 f-结构], [
  #grid(columns: (1fr, 1fr), column-gutter: 0.5em, align: (center + top, center + top))[
    #canvas(length: 1cm, {
      let L = ctlab
      let E = ctedge
      L(4.1, 0.2, "ROOT", size: 5.4pt)
      L(2.4, 0.72, "CPint", size: 5.4pt); L(5.2, 0.72, "INT-MARK", size: 5.3pt)
      L(2.2, 1.28, "CPwh[base]", size: 5.3pt)
      L(0.85, 1.86, "NP[int]", size: 5.3pt); L(2.2, 1.86, "AUXdo[fin]", size: 5.3pt); L(4.05, 1.86, "S[base]", size: 5.3pt)
      L(0.85, 2.45, "PRON[int]", size: 5.3pt); L(0.85, 3.04, "▵ what", size: 5.4pt, fill: rgb("#1f4e9a"))
      L(2.2, 2.45, "did", size: 5.4pt, fill: rgb("#1f4e9a"))
      L(2.9, 2.45, "NP", size: 5.3pt); L(4.75, 2.45, "VPall[base]", size: 5.3pt)
      L(2.55, 3.04, "D", size: 5.3pt); L(3.3, 3.04, "NPadj", size: 5.3pt)
      L(2.55, 3.63, "the", size: 5.4pt, fill: rgb("#1f4e9a"))
      L(3.3, 3.63, "NPzero", size: 5.3pt); L(3.3, 4.22, "N", size: 5.3pt); L(3.3, 4.81, "farmer", size: 5.4pt, fill: rgb("#1f4e9a"))
      L(4.75, 3.04, "VPv[base]", size: 5.3pt); L(4.75, 3.63, "V[base]", size: 5.3pt); L(4.75, 4.22, "see", size: 5.4pt, fill: rgb("#1f4e9a"))
      E(4.1, 0.34, 2.4, 0.58); E(4.1, 0.34, 5.2, 0.58)
      E(2.4, 0.86, 2.2, 1.14)
      E(2.2, 1.42, 0.85, 1.72, dashed: true); E(2.2, 1.42, 2.2, 1.72); E(2.2, 1.42, 4.05, 1.72, dashed: true)
      E(5.2, 0.86, 5.2, 1.1)
      E(0.85, 2.0, 0.85, 2.32); E(0.85, 2.58, 0.85, 2.92); E(2.2, 2.0, 2.2, 2.32)
      E(4.05, 2.0, 2.9, 2.32); E(4.05, 2.0, 4.75, 2.32)
      E(2.9, 2.58, 2.55, 2.92); E(2.9, 2.58, 3.3, 2.92)
      E(2.55, 3.18, 2.55, 3.5); E(3.3, 3.18, 3.3, 3.5); E(3.3, 3.76, 3.3, 4.08); E(3.3, 4.36, 3.3, 4.68)
      E(4.75, 2.58, 4.75, 2.92); E(4.75, 3.18, 4.75, 3.5); E(4.75, 3.76, 4.75, 4.08)
      // 绿色对齐曲线
      let G = rgb("#5aa469")
      draw.line((0.2, 1.95), (0.05, 1.55), (0.6, 1.4), stroke: 0.6pt + G)
      draw.line((6.4, 1.5), (7.2, 1.9), stroke: 0.6pt + G)
    })
    #canvas(length: 1cm, {
      let L = ctlab
      let E = ctedge
      L(4.0, 0.2, "ROOT", size: 5.4pt)
      L(2.65, 0.72, "CProot[int]", size: 5.3pt); L(5.25, 0.72, "INT-MARK", size: 5.3pt)
      L(1.35, 1.3, "DP[int]", size: 5.3pt); L(3.65, 1.3, "Cbar", size: 5.3pt)
      L(1.35, 1.9, "DPx[int]", size: 5.3pt); L(3.25, 1.9, "V[v,fin]", size: 5.3pt)
      L(1.35, 2.5, "PRON[int]", size: 5.3pt); L(2.85, 2.5, "Vx[v,fin]", size: 5.3pt); L(4.55, 2.5, "DP[std]", size: 5.3pt)
      L(1.35, 3.1, "was", size: 5.4pt, fill: rgb("#1f4e9a")); L(2.85, 3.1, "sah", size: 5.4pt, fill: rgb("#1f4e9a"))
      L(4.55, 3.1, "DPx[std]", size: 5.3pt)
      L(3.95, 3.7, "D[std]", size: 5.3pt); L(5.25, 3.7, "NP[comm]", size: 5.3pt)
      L(3.95, 4.3, "der", size: 5.4pt, fill: rgb("#1f4e9a")); L(5.25, 4.3, "N", size: 5.3pt)
      L(5.25, 4.9, "Bauer", size: 5.4pt, fill: rgb("#1f4e9a"))
      E(4.0, 0.34, 2.65, 0.58); E(4.0, 0.34, 5.25, 0.58)
      E(2.65, 0.86, 1.35, 1.16, dashed: true); E(2.65, 0.86, 3.65, 1.16)
      E(5.25, 0.86, 5.25, 1.12)
      E(1.35, 1.44, 1.35, 1.76); E(3.65, 1.44, 3.25, 1.76)
      E(1.35, 2.04, 1.35, 2.36); E(3.25, 2.04, 2.85, 2.36); E(3.25, 2.04, 4.55, 2.36, dashed: true)
      E(1.35, 2.64, 1.35, 2.96); E(2.85, 2.64, 2.85, 2.96); E(4.55, 2.64, 4.55, 2.96)
      E(4.55, 3.24, 3.95, 3.56); E(4.55, 3.24, 5.25, 3.56)
      E(3.95, 3.84, 3.95, 4.16); E(5.25, 3.84, 5.25, 4.16); E(5.25, 4.44, 5.25, 4.76)
    })
  ]
  #v(0.2em)
  #grid(columns: (1fr, 1fr), column-gutter: 1em, align: (center + top, center + top))[
    #scale(66%, reflow: true)[
      #fs(
        ("pred", "‘see〈[4→5:farmer], [2→3:what]〉’"),
        ("pron-int", "[2→3] " + fs(("pred", "‘what’"))),
        ("focus-int", "[2]"),
        ("obj", "[2]"),
        ("subj", "[4→5] " + fs(
          ("pred", "‘farmer’"),
          ("spec", fs(("det", "[8→11] " + fs(("pred", "‘the’"))))),
        )),
      )
    ]
    #scale(66%, reflow: true)[
      #fs(
        ("pred", "‘sehen〈[5→4:Bauer], [3→2:pro]〉’"),
        ("pron-int", "[3→2] " + fs(("pred", "‘pro’"))),
        ("focus-int", "[3]"),
        ("obj", "[3]"),
        ("subj", "[5→4] " + fs(
          ("pred", "‘Bauer’"),
          ("spec", fs(("det", "[11→8] " + fs(("pred", "‘die’"))))),
        )),
      )
    ]
  ]
])

#subsubsec[其他包含 LFG 的平行树库]

若干项目构建了同时包含 LFG 树库和其他类型树库的平行树库。这里介绍三个这样的平行树库。

Sofie 平行树库（Sofie Parallel Treebank）是一个平行语料库，包含约斯坦·贾德（Jostein Gaarder）的小说 *Sofies verden*（《苏菲的世界》）的前几章。选择该文本进行树库建设，是因为它是一部写得很好的文本，已被翻译成许多种语言。北欧树库网络（Nordic Treebank Network）在 2001—2005 年期间基于这些文本开发了丹麦语、爱沙尼亚语、德语、冰岛语和瑞典语的树库。META-NORD 项目#box[#footnote[http://www.meta-net.eu/projects/meta-nord/]]（2011—2013 年）的目标之一是促进树库的可访问性，包括一些未得到维护、已无法访问的树库（Losnegaard et al. 2013）。一个最初在 SMULTRON 项目中开发的英语树库#box[#footnote[https://www.ling.su.se/english/nlp/corpora-and-resources/smultron/stockholm-multilingual-treebank-smultron-1.14047]] 和一个在挪威卑尔根 Uni Computing 开发的格鲁吉亚语树库被加入到 Sofie 集合中。还开发了两个挪威语树库，一个是 LFG 树库，另一个是带有句法和功能范畴的成分结构树库。只有格鲁吉亚语树库和其中一个挪威语树库带有 LFG 标注；其余树库具有各种类型的成分结构标注。在 LFG 挪威语 Sofie 树库的初始版本中，73% 的句子获得了分析。对获得完全剖析但并不完全正确的句子进行的深入研究表明，29% 的句子因语法问题而缺少正确分析，而词汇问题占 71%，其中词库中缺少多词表达是最重要的问题。随后的语法和词库更新使这些句子中超过 90% 获得了正确分析（Losnegaard et al. 2012）。

META-NORD Acquis 平行树库是一个由某欧盟指令译文组成的小型平行语料库。#box[#footnote[Directive 2002/74/EC，来自 Acquis Communautaire（AC），即在成员国适用的欧盟法律总体。]] 欧盟语言丹麦语、爱沙尼亚语、芬兰语、拉脱维亚语和瑞典语，以及非欧盟语言挪威语和冰岛语，都在该集合中有树库。所有语言对都在句子层面进行对齐。挪威语树库包含 LFG 分析，而其他语言具有成分结构或依存标注。

挪威语依存树库（Norwegian Dependency Treebank）由挪威国家图书馆开发（Solberg et al. 2014）；它在 INESS 中以名为 nob-ndt-dep（挪威语博克马尔）和 nno-ndt-dep（挪威语尼诺斯克）的树库提供。该树库还被转换成 Universal Dependencies（UD）标注方案（Øvrelid & Hohle 2016），产生了树库 nob-ud-2.5-dep 和 nno-ud-2.5-dep。同样的文本用 NorGram 剖析以获得 LFG 分析，产生了树库 nob-ndt-lfg 和 nno-ndt-lfg。原始依存标注是自动创建的，但随后对分析进行了人工检查和修正，从而得到一个金标准树库。依存树库包含所有句子的分析，而 LFG 树库覆盖约 90% 的句子。然而，LFG 树库所覆盖句子的分析比依存树库中的分析详细得多。关于 UD 树库（包括与 LFG 分析的比较）的更多内容，见第 4.5 节。


#sec[探索和利用 LFG 树库]

#subsec[INESS Search]

在 INESS 项目之前，没有任何检索工具能够在 LFG f-结构中进行检索。INESS Search（Meurer 2012, 2020, Rosén et al. 2017）正是为填补这一需求而开发的检索工具。它是对 TIGERSearch（Lezius 2002）的重新实现和扩展；TIGERSearch 是为 TIGER 树库（Zinsmeister et al. 2002, Brants et al. 2004）设计的检索系统。INESS Search 保留了 TIGERSearch 查询成分结构树库和依存树库的全部功能，同时扩展了其功能，以便查询像 LFG f-结构这样的完全一般的有向图；此外，它还可用于 HPSG 树库的检索。INESS Search 支持几乎完整的一阶谓词逻辑，包括否定以及存在量词和全称量词，例外是全称量词不能作用于析取。

INESS Search 完全集成在 INESS 基础设施中，并通过其 Web 界面使用。关于 INESS Search 有大量在线文档，既有描述如何开始在 INESS 树库中检索的逐步指南，#box[#footnote[https://clarino.uib.no/iness/page?page-id=INESS_Search_Walkthrough]] 也有对查询语言本身的详尽文档。#box[#footnote[https://clarino.uib.no/iness/page?page-id=INESS_Search]]

除了扩展 TIGERSearch 之外，INESS Search 还对检索表达式的语法作了简化，使其更清晰。假设你想查找带有 AP 修饰语、而该 AP 又包含嵌入 PP 的 NP 的例子，例如例 (5) 中的德语 NP。在 TIGERSearch 中，可以写出例 (6) 中的检索表达式，而例 (7) 是 INESS Search 中一个等价的缩写表达式。

#ex(5)[
  #grid(columns: (auto, auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.5em, align: (left, left, left, left, left, left, left, left),
    [德语], [die], [von], [Slumbewohnern], [unerlaubt], [gebauten], [Lehmhütten]
  )
  #grid(columns: (auto, auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.5em, align: (left, left, left, left, left, left, left, left),
    [], [the], [by], [slum.dwellers], [illegally], [built], [mud.huts]
  )
  #excont[“贫民窟居民非法建造的泥屋”]
]

#ex(6)[
  #raw("[cat=\"NP\"] > #x:[cat=\"AP\"] & #x > [cat=\"PP\"]")
]

#ex(7)[
  #raw("NP > AP > PP")
]

例 (6) 中的 TIGERSearch 表达式可以读作：“存在一个范畴为 NP 的节点，它支配一个范畴为 AP 的节点 \#x；这个相同的 AP 节点 \#x 支配一个范畴为 PP 的节点。”每个节点都有一个变量，但并不总是需要明确写出；在例 (6) 中，必须通过显式变量来指明：被 NP 支配并且支配 PP 的是同一个 AP，否则检索结果会返回所有至少存在一个 NP 支配 AP、并且至少存在一个 AP 支配 PP 的句子。在缩写的 INESS Search 表达式例 (7) 中，这种链式关系是推断出来的，因此在这种情况下不需要显式提及变量。此外，如表 1 所示，节点标签可以直接用于检索表达式，词汇节点和终端节点只需用双引号括起，原子 f-结构值只需用单引号括起。图 13 显示了用检索表达式例 (7) 从 TIGER 树库中得到的检索结果之一，即例 (5) 中的 NP；检索表达式中提到的节点标签在图中以红色高亮显示。

#tableblock(1, [INESS Search 中缩写语法的一些例子], table(
  columns: (auto, auto, 1fr),
  stroke: (x, y) => if y == 0 { (bottom: 0.6pt + luma(80)) } else { (bottom: 0.3pt + luma(190)) },
  inset: (x: 4pt, y: 3pt),
  align: (left + top, left + top, left + top),
  [#th[表达式]], [#th[缩写]], [#th[说明]],
  [#tc[#raw("[cat=\"NP\"]")]], [#tc[#raw("NP")]], [#tc[节点标签]],
  [#tc[#raw("[word=\"book\"]")]], [#tc[#raw("\"book\"")]], [#tc[依存树库中的词汇节点；LFG 和短语结构树库中的终端节点]],
  [#tc[#raw("[atom=\"sg\"]")]], [#tc[#raw("'sg'")]], [#tc[LFG 树库中的原子 f-结构值]],
  [#tc[#raw("[PP > #x:NP & #x > PP]")]], [#tc[#raw("PP > NP > PP")]], [#tc[关系的链式连接]],
))

#figblock(13, [例 (5) 的 TIGER 树（http://hdl.handle.net/11495/D8B8-3970-851A-3\@dep101299）], [
  #align(center)[
    #canvas(length: 1cm, {
      let L = ctlab
      let E = ctedge
      L(4.8, 0.25, "NP", size: 6pt, fill: rgb("#c0392b"))
      L(1.2, 0.95, "NK", size: 5.8pt); L(4.8, 0.95, "NK", size: 5.8pt); L(7.8, 0.95, "NK", size: 5.8pt)
      L(4.8, 1.65, "AP", size: 6pt, fill: rgb("#c0392b"))
      L(3.6, 2.35, "SBP", size: 5.8pt); L(4.8, 2.35, "MO", size: 5.8pt); L(6.15, 2.35, "HD", size: 5.8pt)
      L(3.6, 3.05, "PP", size: 6pt, fill: rgb("#c0392b"))
      L(2.85, 3.75, "AC", size: 5.8pt); L(4.25, 3.75, "NK", size: 5.8pt)
      L(1.2, 3.75, "die", size: 5.8pt, fill: luma(15)); L(2.85, 4.45, "von", size: 5.8pt, fill: luma(15))
      L(4.25, 4.45, "Slumbewohnern", size: 5.6pt, fill: luma(15))
      L(4.8, 3.05, "unerlaubt", size: 5.8pt, fill: luma(15))
      L(6.15, 3.05, "gebauten", size: 5.8pt, fill: luma(15))
      L(7.8, 1.65, "Lehmhütten", size: 5.8pt, fill: luma(15))
      E(4.8, 0.38, 1.2, 0.82); E(4.8, 0.38, 4.8, 0.82); E(4.8, 0.38, 7.8, 0.82)
      E(4.8, 1.08, 4.8, 1.52)
      E(4.8, 1.78, 3.6, 2.22); E(4.8, 1.78, 4.8, 2.22); E(4.8, 1.78, 6.15, 2.22)
      E(3.6, 2.48, 3.6, 2.92)
      E(3.6, 3.18, 2.85, 3.62); E(3.6, 3.18, 4.25, 3.62)
      E(1.2, 1.08, 1.2, 3.62)
      E(2.85, 3.88, 2.85, 4.32); E(4.25, 3.88, 4.25, 4.32)
      E(4.8, 2.48, 4.8, 2.92); E(6.15, 2.48, 6.15, 2.92)
      E(7.8, 1.08, 7.8, 1.52)
    })
  ]
])

#subsec[用 INESS Search 查询]

要制定有针对性、表述良好的检索表达式，前提是了解树库中的分析。快速获得这种知识的一种方法，是用 XLE-Web 剖析包含你感兴趣的那类语法现象的句子，并研究其分析。假设我们想检索被动句。例 (8) 中的挪威语被动句在 XLE-Web 中剖析时得到图 14 的分析。

#ex(8)[
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.5em, align: (left, left, left, left, left, left),
    [挪威语], [Verden], [ble], [skapt], [av], [Gud.]
  )
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.5em, align: (left, left, left, left, left, left),
    [], [world.def.sg], [was], [created], [by], [God]
  )
  #excont[“世界是由上帝创造的。”]
]

考察 f-结构可以看出，动词 *skape*“创造”是 xcomp 的中心词。它是一个二元谓词，其第一个论元是 obl-ag（即 *Gud*“上帝”）的 pred，也就是施事。xcomp 还有一个属性—值对 ‘passive +’。因此，可以像例 (9) 所示那样，利用这些 f-结构特征来表述一个检索带施事短语的被动句的简单检索表达式。

#ex(9)[
  #raw("#x >PASSIVE #y:'+' & #x >OBL-AG")
]

这个表达式可以读作：“存在一个 f-结构 \#x，它具有一个值为 ‘+’ 的属性 passive（绑定到 \#y），并且这个相同的 f-结构 \#x 还具有一个属性 obl-ag。”

INESS Search 中的否定运算符允许用户根据句子不应具有的性质来限制检索。例 (10) 中的检索表达式（其中感叹号是否定运算符）检索不带施事短语的被动句。例 (11) 中的句子就是该表达式找到的句子之一；它的 c-结构和 f-结构如图 15 所示。检索表达式中用显式变量命名的 f-结构节点在检索结果中以红色标出。在 f-结构中，我们注意到 xcomp 没有 obl-ag，并且主 pred 的第一个论元是 ‘null’。

#ex(10)[
  #raw("#x >PASSIVE #y:'+' & #x !>OBL-AG")
]

#ex(11)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.5em, align: (left, left, left, left, left),
    [挪威语], [Hvordan], [er], [verden], [skapt?]
  )
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.5em, align: (left, left, left, left, left),
    [], [how], [is], [world.def.sg], [created]
  )
  #excont[“世界是怎样被创造出来的？”]
]

#figblock(14, [例 (8) 被动句在 XLE-Web 中的 c-结构和 f-结构], [
  #grid(columns: (6.3cm, 1fr), column-gutter: 0.8em, align: (center + top, center + top))[
    #canvas(length: 1cm, {
      let L = ctlab
      let E = ctedge
      L(2.45, 0.22, "ROOT", size: 5.8pt)
      L(1.45, 0.82, "IP", size: 5.8pt); L(3.55, 0.82, "PERIOD", size: 5.8pt)
      L(3.55, 1.42, ".", size: 6pt, fill: rgb("#1f4e9a"))
      L(0.55, 1.62, "NP", size: 5.8pt); L(2.0, 1.62, "I'aux", size: 5.8pt)
      L(0.55, 2.32, "N", size: 5.8pt); L(0.55, 3.02, "verden", size: 5.7pt, fill: rgb("#1f4e9a"))
      L(1.35, 2.32, "Vauxfin", size: 5.8pt); L(2.85, 2.32, "Saux", size: 5.8pt)
      L(1.35, 3.02, "ble", size: 5.7pt, fill: rgb("#1f4e9a"))
      L(2.85, 3.02, "VPauxmain", size: 5.8pt)
      L(2.85, 3.72, "VP", size: 5.8pt)
      L(2.15, 4.42, "Vsup", size: 5.8pt); L(3.55, 4.42, "PPav", size: 5.8pt)
      L(2.15, 5.12, "skapt", size: 5.7pt, fill: rgb("#1f4e9a")); L(3.55, 5.12, "Pav", size: 5.8pt); L(4.55, 5.12, "PROPP", size: 5.8pt)
      L(3.35, 5.82, "av", size: 5.7pt, fill: rgb("#1f4e9a")); L(4.55, 5.82, "PROP", size: 5.8pt)
      L(4.55, 6.52, "Gud", size: 5.7pt, fill: rgb("#1f4e9a"))
      E(2.45, 0.36, 1.45, 0.68); E(2.45, 0.36, 3.55, 0.68)
      E(3.55, 0.96, 3.55, 1.26); E(1.45, 0.96, 0.55, 1.46, dashed: true); E(1.45, 0.96, 2.0, 1.46)
      E(0.55, 1.76, 0.55, 2.18); E(0.55, 2.46, 0.55, 2.88)
      E(2.0, 1.76, 1.35, 2.18); E(2.0, 1.76, 2.85, 2.18)
      E(1.35, 2.46, 1.35, 2.88); E(2.85, 2.46, 2.85, 2.88)
      E(2.85, 3.16, 2.85, 3.58)
      E(2.85, 3.86, 2.15, 4.28); E(2.85, 3.86, 3.55, 4.28, dashed: true)
      E(2.15, 4.56, 2.15, 4.98); E(3.55, 4.56, 3.55, 4.98, dashed: true); E(3.55, 5.26, 3.35, 5.68); E(3.55, 5.26, 4.55, 5.68)
      E(4.55, 5.96, 4.55, 6.38)
    })
    #scale(66%, reflow: true)[
      #fs(
        ("pred", "‘bli-pass〈[15:skape]〉[2:verden]’"),
        ("tns-asp", "[14] " + fs(("tense", "past, mood indicative"))),
        ("topic", fs(
          ("pred", "‘verden’"),
          ("ntype", fs(("nsem", fs(("common", "count"))), ("nsyn", "common"))),
          ("gend", "neut −, masc +, fem −"),
          ("num", "sg, def-morph +, def +, case nom"),
        )),
        ("xcomp", "[17] " + fs(
          ("pred", "‘skape〈[17:Gud], [2:verden]〉’"),
          ("obl-ag", "[17] " + fs(
            ("pred", "‘Gud’"),
            ("ntype", fs(("nsem", fs(("proper", "name"))), ("nsyn", "proper"))),
            ("gend", "masc +, fem −"),
            ("pers", "3, num sg, def +, case obl"),
            ("ptype", "nosem, pform av"),
          )),
          ("subj", "[2]"),
          ("vtype", "main, vform sup, passive +, pass-type periph"),
        )),
        ("subj", "[2]"),
        ("vtype", "aux, vform fin, stmt-type decl"),
      )
    ]
  ]
])

#figblock(15, [例 (11) 被动句的 c-结构和 f-结构（http://hdl.handle.net/11495/D8B8-3970-851A-3\@lfg6174124）], [
  #grid(columns: (6.3cm, 1fr), column-gutter: 0.8em, align: (center + top, center + top))[
    #canvas(length: 1cm, {
      let L = ctlab
      let E = ctedge
      L(2.55, 0.22, "ROOT", size: 5.8pt)
      L(1.55, 0.82, "IP", size: 5.8pt); L(3.75, 0.82, "INT-MARK", size: 5.7pt)
      L(3.75, 1.42, "?", size: 6.4pt, fill: rgb("#1f4e9a"))
      L(0.55, 1.62, "ADVpint", size: 5.8pt); L(2.15, 1.62, "I'aux", size: 5.8pt)
      L(0.55, 2.32, "ADvint", size: 5.8pt); L(1.55, 2.32, "Vauxfin", size: 5.8pt); L(3.05, 2.32, "Saux", size: 5.8pt)
      L(0.55, 3.02, "Hvordan", size: 5.7pt, fill: rgb("#1f4e9a")); L(1.55, 3.02, "er", size: 5.7pt, fill: rgb("#1f4e9a"))
      L(2.75, 3.02, "NP", size: 5.8pt); L(4.0, 3.02, "VPauxmain", size: 5.8pt)
      L(2.75, 3.72, "N", size: 5.8pt); L(2.75, 4.42, "verden", size: 5.7pt, fill: rgb("#1f4e9a"))
      L(4.0, 3.72, "VP", size: 5.8pt); L(4.0, 4.42, "Vsup", size: 5.8pt)
      L(4.0, 5.12, "skapt", size: 5.7pt, fill: rgb("#1f4e9a"))
      E(2.55, 0.36, 1.55, 0.68); E(2.55, 0.36, 3.75, 0.68)
      E(3.75, 0.96, 3.75, 1.26); E(1.55, 0.96, 0.55, 1.46, dashed: true); E(1.55, 0.96, 2.15, 1.46)
      E(0.55, 1.76, 0.55, 2.18); E(0.55, 2.46, 0.55, 2.88)
      E(2.15, 1.76, 1.55, 2.18); E(2.15, 1.76, 3.05, 2.18)
      E(1.55, 2.46, 1.55, 2.88)
      E(3.05, 2.46, 2.75, 2.88, dashed: true); E(3.05, 2.46, 4.0, 2.88)
      E(2.75, 3.16, 2.75, 3.58); E(2.75, 3.86, 2.75, 4.28)
      E(4.0, 3.16, 4.0, 3.58); E(4.0, 3.86, 4.0, 4.28); E(4.0, 4.56, 4.0, 4.98)
    })
    #scale(62%, reflow: true)[
      #fs(
        ("pred", "‘være-pass〈[9:skape]〉[4:verden]’"),
        ("tns-asp", "[8] " + fs(("tense", "pres, mood indicative"))),
        ("focus-int", "{ [2] }"),
        ("adjunct", "[1] " + fs(("pred", "‘hvordan’"), ("adv-type", "manner"))),
        ("xcomp", "[#x] " + fs(
          ("pred", "‘skape〈NULL, [4:verden]〉’"),
          ("subj", "[4] " + fs(
            ("pred", "‘verden’"),
            ("ntype", fs(("nsem", fs(("common", "count"))), ("nsyn", "common"))),
            ("gend", "neut −, masc +, fem −"),
            ("num", "sg, def-morph +, def +, case nom"),
          )),
          ("vtype", "main, vform sup, passive +, pass-type periph"),
        )),
        ("subj", "[2]"),
        ("vtype", "aux, vform fin, stmt-type int"),
      )
    ]
  ]
])

#subsec[基于示例的入门介绍]

对一些研究者来说，即使引入了各种简化，INESS Search 仍可能难以使用。为了帮助 NorGramBank 用户表述检索表达式，我们编写了一个基于示例的检索系统入门介绍。#box[#footnote[该入门介绍为挪威语，是 INESS 文档的一部分：https://clarino.uib.no/iness/page?page-id=norgram-soek#innledning。]] 它以挪威语参考语法 *Norsk referansegrammatikk*（Faarlund et al. 1997）及其中的章节和例子为基础。挪威语句法领域的大多数研究者都会熟悉这本书中相当中立的理论分析，其目标是为他们提供所关注构式的 LFG 分析，包括书中讨论这些构式的页码。对每个构式，基于示例的文档提供一个句子的 LFG 分析，并附有解释该分析的评论。文档还提供一个能够找到该构式的检索表达式，以及该表达式的释义和较长的散文式说明。最后，还会列出几个匹配的句子。

一种在没有树库时很难检索的构式类型，是不带补足语化词（complementizer）的关系从句。在没有句法标注的语料库中并不容易找到这些句子，因此这很好地说明了树库的附加价值。不带补足语化词的关系从句的检索表达式见例 (12)。

#ex(12)[
  #raw("#x >(ADJUNCT $) #f >TOPIC-REL #g\n& #f >OBJ #g & #f >CLAUSE-TYPE 'rel'\n& !(#f >COMP-FORM)\n& !(#x >PRON-TYPE 'free')")
]

这个检索表达式可以读作：“一个 f-结构 \#x 具有值为某个 f-结构 \#f 的 adjunct 属性；此外，\#f 具有值为 \#g 的 topic-rel 属性，以及值同为 \#g 的 obj 属性；\#f 还具有值为 ‘rel’ 的 clause-type 属性，并且不具有 comp-form 属性；f-结构 \#x 不具有值为 ‘free’ 的 pron-type 属性（最后一条规定确保不会找到自由关系从句）。”在 NorGramBank 中用这个表达式找到的一个例句见例 (13)，其中加粗的关系从句 *jeg så* 缺少补足语化词。

#ex(13)[
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.5em, align: (left, left, left, left, left, left),
    [挪威语], [Alt], [jeg], [så], [var], [frontlykt-ene.]
  )
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.5em, align: (left, left, left, left, left, left),
    [], [all], [I], [saw], [was], [headlight-def.pl]
  )
  #excont[“我所看到的一切就是那些车头灯。”]
]


#subsec[使用模板检索]

INESS Search 的进一步简化是实现了检索模板，它把完整的参数化检索表达式缩写起来。对挪威语树库 NorGramBank，已经提供了一些这样的模板，主要为了词典编纂者的利益。#box[#footnote[挪威语文档：https://clarino.uib.no/iness/documentation/INESS-Sketch-veiledning-2020.pdf]] 模板免去了理解往往复杂的检索表达式的需要，因为用户可以根据对模板意图的描述来选择模板，但如果需要，也可以查看完整的表达式。模板是参数化的，即用户可以为单词或词元形式、谓词或语法特征等一个或多个参数填入值。

假设你想知道在某些动词之后，带补足语化词和不带补足语化词的名词性补足语从句有多常见。图 16 所示的名为 AT-verbwithandwithout(\@verb) 的模板可用于这一目的。用户填入动词，这里是 *fortelle*“告诉、叙述”，然后点击“运行查询”。检索结果以表格呈现，按是否包含补足语化词排序。我们看到，带这个动词的补足语从句的绝大多数出现，即 21,465 次（97.5%），确实带有补足语化词。这可以与图 17 所示的动词 *tro*“认为、持有看法”的结果相比较。对这个动词来说，带补足语化词的用法比例只有 33.8%。在这张截图中，用户点击了表格的第一行，显示该动词不带补足语化词的出现次数（66,258）。这会显示包含这种模式的所有句子的列表。这里用户点击了两次“下一页”以转到第 3 页；命中结果如此之多，以至于列表共有 3,313 页。当用户将鼠标悬停在某个句子上时，列表右侧会显示一个简化的 f-结构。点击某个句子会把用户带到句子页面，在那里显示 c-结构和完整的 f-结构。默认情况下，这个模板中使用的相当复杂的检索表达式是隐藏的，如图 16 所示。在图 17 中，用户点击了模板名称，从而展开了检索表达式。在这张图中还显示了更详细的散文式说明，它是通过点击说明中加粗的、更紧凑的部分得到的。

#figblock(16, [动词 *fortelle*“告诉、叙述”带与不带补足语化词的名词性从句检索模板], [
  #uibox[
    #uih(size: 8pt)[搜索模板：AT-verbwithandwithout(\@verb)]
    #v(0.1em)
    #grid(columns: (auto, auto, auto), column-gutter: 0.6em, row-gutter: 0.5em, align: (left, center, left),
      [参数：动词], [#box(width: 3.2cm, fill: luma(242), stroke: 0.3pt + luma(160), inset: 2pt, text(size: 6pt)[fortelle])], [#box(fill: luma(232), stroke: 0.3pt + luma(140), inset: (x: 4pt, y: 1.5pt), text(size: 6pt)[运行查询])]
    )
    #v(0.15em)
    #line(length: 100%, stroke: 0.4pt + luma(190))
    #text(size: 6.2pt)[匹配句子：21970 个。用时：4.75 秒。匹配类型：2。匹配总数：22014。]
    #v(0.1em)
    #grid(columns: (1fr, auto, auto), column-gutter: 0.7em, row-gutter: 0.5em, align: (left, right, right),
      stroke: (x, y) => if y == 0 { (bottom: 0.5pt + luma(90)) } else { none },
      [#text(weight: "bold", size: 6pt)[匹配项]], [#text(weight: "bold", size: 6pt)[出现次数]], [#text(weight: "bold", size: 6pt)[百分比]],
      [fortelle + at（带补足语化词）], [21465], [97.5%],
      [fortelle（不带补足语化词）], [549], [2.5%],
    )
    #v(0.15em)
    #line(length: 100%, stroke: 0.3pt + luma(200))
    #text(size: 5.9pt)[示例（第 1 页，共 1074 页）：]
    #v(0.1em)
    #text(size: 5.8pt)[
      ● 汉娜告诉我，她将在那里............\#1\
      ● 他说，他没有时间............\#2\
      ● 她解释说，他们不得不离开............\#3
    ]
  ]
])

#figblock(17, [动词 *tro*“认为、持有看法”带与不带补足语化词的名词性从句检索模板], [
  #uibox[
    #uih(size: 8pt)[搜索模板：AT-verbwithandwithout(\@verb)]
    #v(0.1em)
    #grid(columns: (auto, auto, auto), column-gutter: 0.6em, row-gutter: 0.5em, align: (left, center, left),
      [参数：动词], [#box(width: 2.4cm, fill: luma(242), stroke: 0.3pt + luma(160), inset: 2pt, text(size: 6pt)[tro])], [#box(fill: luma(232), stroke: 0.3pt + luma(140), inset: (x: 4pt, y: 1.5pt), text(size: 6pt)[运行查询])]
    )
    #v(0.15em)
    #text(size: 6.2pt)[#text(weight: "bold")[展开后的查询：] #raw("#x >(ADJUNCT $) #f >TOPIC-REL #g & #f >OBJ #g & #f >CLAUSE-TYPE 'rel' & !(#f >COMP-FORM) & !(#x >PRON-TYPE 'free')")]
    #v(0.12em)
    #text(size: 6.1pt)[#text(weight: "bold")[说明：] 查找带补足语化词（at）和不带补足语化词的名词性补足语从句，其补足语由给定的动词支配。]
    #v(0.15em)
    #line(length: 100%, stroke: 0.4pt + luma(190))
    #text(size: 6.2pt)[匹配句子：99965 个。用时：11.54 秒。匹配类型：4。匹配总数：100673。]
    #v(0.1em)
    #grid(columns: (1fr, auto, auto), column-gutter: 0.7em, row-gutter: 0.5em, align: (left, right, right),
      stroke: (x, y) => if y == 0 { (bottom: 0.5pt + luma(90)) } else { none },
      [#text(weight: "bold", size: 6pt)[匹配项]], [#text(weight: "bold", size: 6pt)[出现次数]], [#text(weight: "bold", size: 6pt)[百分比]],
      [tro（不带补足语化词）], [66258], [66.2%],
      [tro + at（带补足语化词）], [33407], [33.8%],
    )
    #v(0.15em)
    #line(length: 100%, stroke: 0.3pt + luma(200))
    #text(size: 5.9pt)[点击第一行后显示第 3 页，共 3313 页：]
    #v(0.1em)
    #text(size: 5.8pt)[
      ● 我认为他明天会来............\#1\
      ● 她说他从来没有去过那里............\#2\
      ● 他们相信这件事将会成功............\#3
    ]
    #v(0.12em)
    #text(size: 5.7pt)[悬停于某一结果右侧显示的简化 f-结构：]
    #align(center)[#scale(85%, reflow: true)[#fs(("pred", "‘tro〈(↑ SUBJ)(↑ COMP)〉’"), ("comp", fs(("pred", "‘komme〈(↑ SUBJ)〉’"))))]]
  ]
])

Rauset et al. (2021) 提供了在挪威若干词典项目中使用 NorGramBank 模板检索的具体例子。词典编纂者使用模板来考察单词的用法和频率。最常见的动词配价框架，以及它们最常与哪些介词和/或小品词共现，是通过使用模板 V-argframes(\@V) 来考察的；这个模板还提供关于动词是否以反身形式出现的证据。模板 ADJ-attrib-or-nominal(\@ADJ) 和 V-attr-or-pred-ptc(\@V) 提供关于分词的名词性和形容词性用法的证据，这种用法有时是创建派生形容词单独词条的基础。

对于处理具有许多义项的高频词，能够为搭配（colligation）提供证据的有针对性查询很有用。模板 N-argofverbs(\@N) 提供一个按频率排序的列表，列出以某个名词作为第一或第二论元出现的动词。这样的结果帮助词典编纂者判断旧版词典中的义项划分是否仍然合理，或者是否应通过增加或删除区分，或例如通过提升某个现在比过去更常见的义项来作出改变。

一个缺少义项的词例是反身动词 *utmerke seg*“使自己出众”，它原本被定义为只有正面含义。然而，词典编纂者并不认为这是准确的。他们使用模板 V-prepobj(\@V,\@P) 来考察哪些词作为介词 *med*“和”和 *ved*“由、在”的宾语出现。检索结果显示名词 *mangel*“缺乏”作为 *ved* 的宾语出现了若干次；例 (14) 给出了其中一个例子。这次检索以及类似检索为确立该动词带有负面含义的新次义项提供了经验支持。

#ex(14)[
  #text(size: 8.6pt)[挪威语（http://hdl.handle.net/11495/D8B8-3970-851A-3\@lfg14979442）]
  #grid(columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.42em, align: (left, left, left, left, left, left, left, left, left, left, left, left, left),
    [Han], [vil], [...], [utmerke], [seg], [med], [mangel], [på], [konsistens], [i], [sine], [handlingsvalg], [...]
  )
  #grid(columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.42em, align: (left, left, left, left, left, left, left, left, left, left, left, left, left),
    [he], [will], [], [distinguish], [refl], [with], [lack], [of], [consistency], [in], [his], [action.choice], []
  )
  #excont[“他将……以在选择行动时缺乏一致性来使自己出众……”]
]

#subsec[LFG 树库与依存树库中检索的比较]

依存树库是使用最广泛的树库类型，尤其是通过 Universal Dependencies（UD）倡议。#box[#footnote[https://universaldependencies.org]] UD 树库以依存语法为基础，依存语法在词与词之间指派依存关系，并不分析短语和成分结构关系（Tesnière 1959）。一个重要的早期依存树库是布拉格依存树库（Prague Dependency Treebank；Hajič et al. 2001）。在 INESS 提供的树库中，依存树库数量最多（250 个），其中 UD 树库占大多数（200 个）。在撰写本文时，INESS 中的最新版本是 2.8。INESS 还保留较早的版本，从而可以追踪版本之间的进展。

例 (15) 中句子的 LFG 分析和 UD 分析分别如图 18 和图 19 所示。对于两个树库，都可以显示关于词元、词性和形态特征的信息（对依存树库，点击词；对 LFG 树库，点击前终结节点）。图 18 中的 c-结构显示了句子的层级短语结构，并用丰富的句法范畴清单加以标注。相应的 f-结构编码了语法功能、语法特征以及谓词—论元关系，后者体现在动词的语义形式中。图 19 中的依存结构比 LFG 结构更浅、细节更少。词与词之间的依存关系由从词指向其依存项的带标签箭头表示。

#ex(15)[
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.5em, align: (left, left, left, left, left, left),
    [挪威语], [Han], [hadde], [aldri], [vært], [lykkeligere.]
  )
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.5em, align: (left, left, left, left, left, left),
    [], [he], [had], [never], [been], [happier]
  )
  #excont[“他从未如此幸福过。”]
]

#figblock(18, [例 (15) 句子的 LFG 分析（http://hdl.handle.net/11495/D8B8-3970-851A-3\@lfg4292653）], [
  #grid(columns: (6.4cm, 1fr), column-gutter: 0.8em, align: (center + top, center + top))[
    #canvas(length: 1cm, {
      let L = ctlab
      let E = ctedge
      L(2.55, 0.22, "ROOT", size: 5.8pt)
      L(1.5, 0.82, "IP", size: 5.8pt); L(3.7, 0.82, "PERIOD", size: 5.8pt)
      L(3.7, 1.42, ".", size: 6pt, fill: rgb("#1f4e9a"))
      L(0.6, 1.62, "PRONP", size: 5.8pt); L(2.2, 1.62, "I'aux", size: 5.8pt)
      L(0.6, 2.32, "PRON", size: 5.8pt); L(1.65, 2.32, "Vauxfin", size: 5.8pt); L(3.15, 2.32, "Saux", size: 5.8pt)
      L(0.6, 3.02, "Han", size: 5.7pt, fill: rgb("#1f4e9a")); L(1.65, 3.02, "hadde", size: 5.7pt, fill: rgb("#1f4e9a"))
      L(2.35, 3.02, "ADVneg", size: 5.8pt); L(3.85, 3.02, "VPauxmain", size: 5.8pt)
      L(2.35, 3.72, "aldri", size: 5.7pt, fill: rgb("#1f4e9a"))
      L(3.85, 3.72, "VPcop", size: 5.8pt)
      L(3.25, 4.42, "Vcopsup", size: 5.8pt); L(4.65, 4.42, "AP", size: 5.8pt)
      L(3.25, 5.12, "vært", size: 5.7pt, fill: rgb("#1f4e9a")); L(4.65, 5.12, "A", size: 5.8pt)
      L(4.65, 5.82, "lykkeligere", size: 5.7pt, fill: rgb("#1f4e9a"))
      E(2.55, 0.36, 1.5, 0.68); E(2.55, 0.36, 3.7, 0.68)
      E(3.7, 0.96, 3.7, 1.26); E(1.5, 0.96, 0.6, 1.46, dashed: true); E(1.5, 0.96, 2.2, 1.46)
      E(0.6, 1.76, 0.6, 2.18)
      E(2.2, 1.76, 1.65, 2.18); E(2.2, 1.76, 3.15, 2.18)
      E(0.6, 2.46, 0.6, 2.88); E(1.65, 2.46, 1.65, 2.88)
      E(3.15, 2.46, 2.35, 2.88, dashed: true); E(3.15, 2.46, 3.85, 2.88)
      E(2.35, 3.16, 2.35, 3.58)
      E(3.85, 3.16, 3.85, 3.58)
      E(3.85, 3.86, 3.25, 4.28); E(3.85, 3.86, 4.65, 4.28, dashed: true)
      E(3.25, 4.56, 3.25, 4.98); E(4.65, 4.56, 4.65, 4.98); E(4.65, 5.26, 4.65, 5.68)
    })
    #scale(62%, reflow: true)[
      #fs(
        ("pred", "‘ha-perf〈[8:være]〉[4:han]’"),
        ("tns-asp", "[7] " + fs(("tense", "past, mood indicative"))),
        ("topic", fs(
          ("pred", "‘han’"),
          ("ntype", fs(("nsyn", "pronoun"))),
          ("gend", "neut −, masc +, fem −"),
          ("ref", "+, pron-type pers, pron-form han, pers 3, num sg, gend-sem male, def +, case nom"),
        )),
        ("adjunct", "[2] " + fset(fs(("pred", "‘aldri’"), ("adv-type", "neg")))),
        ("xcomp", fs(
          ("pred", "‘være〈[4:han], [10:lykkelig]〉’"),
          ("predlink", "[10] " + fs(
            ("pred", "‘lykkelig’"),
            ("gend", "[5]"),
            ("adjunct", "[11] " + fset("[12] " + fs(("pred", "‘mer’"), ("degree", "comparative, deg-dim pos")))),
            ("num", "sg, degree comparative, deg-dim pos, atype predicative"),
          )),
          ("subj", "[4]"),
          ("vtype", "main, vform sup"),
        )),
        ("subj", "[4]"),
        ("vtype", "aux, vform fin, stmt-type decl, perf +"),
      )
    ]
  ]
])

#figblock(19, [例 (15) 句子的 UD 分析（http://hdl.handle.net/11495/D8B8-3970-851A-3\@dep8965528）], [
  #align(center)[
    #canvas(length: 1cm, {
      let L(x, y, body, size: 7pt, fill: luma(25)) = draw.content((x, y), text(size: size, fill: fill, font: ("Times New Roman", "Noto Sans SC"), body))
      // 词与词元
      L(1.2, 6.5, "ROOT", size: 7pt)
      L(2.35, 6.5, "Han", size: 7pt); L(3.6, 6.5, "hadde", size: 7pt); L(4.85, 5.7, "aldri", size: 7pt)
      L(6.1, 6.5, "vært", size: 7pt); L(7.6, 6.5, "lykkeligere", size: 7pt); L(9.3, 6.5, ".", size: 7pt)
      L(2.35, 5.7, "han", size: 6pt, fill: luma(120)); L(3.6, 5.7, "ha", size: 6pt, fill: luma(120))
      L(4.85, 5.7, "aldri", size: 6pt, fill: luma(120)); L(6.1, 5.7, "være", size: 6pt, fill: luma(120))
      L(7.6, 5.7, "lykkelig", size: 6pt, fill: luma(120)); L(9.3, 5.7, "$.", size: 6pt, fill: luma(120))
      // 节点圆点
      let dots = ((1.2, 5.0), (2.35, 5.0), (3.6, 5.0), (4.85, 5.0), (6.1, 5.0), (7.6, 5.0), (9.3, 5.0))
      for d in dots { draw.circle(d, radius: 0.08, fill: luma(40)) }
      // 依存标签框
      let dep(x, y, lab, w: 0.85) = draw.content((x, y), box(fill: rgb("#eef5fc"), stroke: 0.45pt + rgb("#2b6cb0"), inset: (x: 3pt, y: 1.4pt), text(size: 6.2pt, lab)))
      dep(4.9, 0.25, "root", w: 0.85)
      dep(4.25, 0.85, "nsubj")
      dep(4.85, 1.45, "aux")
      dep(5.25, 2.05, "advmod")
      dep(6.1, 2.65, "cop")
      dep(8.1, 2.65, "punct")
      // 箭头（用折线路径模拟圆角弧线）
      let st = (paint: luma(35), thickness: 0.65pt)
      let arrow = (end: "stealth", fill: luma(20), scale: 0.55)
      // root: 从 hadde 到 ROOT 的弧线（由上方回到左侧）
      draw.line((0.6, 0.25), (0.6, 4.9), (1.2, 5.0), stroke: st)
      draw.line((3.6, 4.9), (3.6, 0.6), (7.2, 0.6), (7.2, 4.9), (7.6, 5.0), stroke: st)
      // nsubj: Han 到 hadde
      draw.line((2.35, 0.85), (2.35, 4.85), (3.6, 5.0), stroke: st)
      // aux: hadde? 这里按原图画出词间弧线
      draw.line((3.6, 1.45), (3.6, 2.2), (7.1, 2.2), (7.1, 4.9), (7.6, 5.0), stroke: st)
      // advmod: aldri 到 vært
      draw.line((4.85, 2.05), (4.85, 4.85), (6.1, 5.0), stroke: st)
      // cop: vært 到 lykkeligere
      draw.line((6.1, 2.65), (6.1, 4.85), (7.6, 5.0), stroke: st)
      // punct: . 到 lykkeligere
      draw.line((8.1, 2.65), (8.1, 4.85), (9.3, 5.0), stroke: st)
      // 省略：为保持清晰，依赖关系标签按原图保留
    })
  ]
])


深层分析使 LFG 树库比依存树库具有更好的检索可能性。Rosén et al. (2020) 比较了在挪威语依存树库的 UD 版本与 NorGramBank 中相同文本的检索。那里给出的例子是检索动词的第一论元。在 LFG 树库中，这可以直接做到，但在依存树库中要困难得多，因为那里没有编码谓词—论元结构。动词的第一论元可以是主动动词或谓词性现在分词的 subject，被动动词的施事短语，或定语性现在分词的中心词。而且由于 UD 指南允许对其中一些可能性采用若干种标注方式，创建一个能够涵盖它们的检索表达式极其复杂。关于这一比较的更多细节，见 Rosén et al. (2020)。

#sec[LFG 树库与其他树库之间的转换]

除了用语法进行纯粹的剖析库建设之外，人们还使用了其他方法来构建树库，例如在形式体系之间转换，或用额外信息丰富树库。Universal Dependencies 倡议在某种程度上与 ParGram 相似，因为两种方法都旨在对跨语言的可比项目和结构指派共同的标注。

由于依存关系可以标注为 subject 和 object 等语法功能，依存结构与 LFG 中的 f-结构有相似之处。PARC 700 Dependency Bank 是一个依存格式的树库，基于在 PARC 开发的英语 LFG 语法（King et al. 2003）。该语料库的创建仅仅是为了制作一个依存库。LFG 分析被转换成依存图，但并没有创建一个 LFG 树库本身。

第 3.2 节提到的 TIGER 语料库，利用 ParGram 项目的大规模德语 LFG 语法来半自动地创建 TIGER 树库标注。语法用于完全剖析，随后进行半自动消歧并自动转换成树库格式（Zinsmeister et al. 2002）。TIGER 的混合表征结构结合了成分分析和功能依存，从 LFG 语法提供的 c-结构和 f-结构信息中获益。

反过来，也可以像 Frank et al. (2003) 和 Cahill (2004) 所建议的那样，用功能结构丰富面向短语结构的树库资源，从而创建 LFG 树库。关于语法归纳的更多内容，见 Cahill & Way 2023 [本卷]。

Forst (2003) 描述了一种把 TIGER 树库转换为德语 LFG ParGram 语法测试集的方法。该转换利用了 XLE 中的机器翻译转换系统。

最近，Meurer (2017) 和 Przepiórkowski & Patejuk (2020) 提出了从 LFG 分析转换到依存结构的详细算法。后者遵循更标准的假设，即 f-结构为开发依存树提供了良好的基础，而前者以 c-结构为起点，但将其与 f-结构中的信息结合起来。

#sec[结论]

本章介绍了 LFG 树库，并通篇用 INESS 树库基础设施的工具和可视化加以说明。文中描述了通过增量剖析库建设，同步开发 LFG 语法与树库的过程。文章介绍了若干语言的大型和小型 LFG 剖析库。还解释了用 INESS Search 检索 LFG 树库的几种不同方法：用户可以借助 XLE-Web 和 INESS Search 文档自己编写检索表达式；可以通过查阅基于示例的检索文档来找到针对自己感兴趣现象的检索表达式；还可以使用只需要填入一个或多个检索项的检索模板。文章比较了 LFG 树库与其他树库，并表明 LFG 树库中更详细、更精细的标注比更简单的标注提供了更丰富的研究机会。

虽然 INESS 已经发展了十多年，但该系统，尤其是其界面，将继续演化。因此，未来的交互可能与本章所示的交互和屏幕显示略有不同。

尽管 LFG 树库无疑是研究和开发的重要资源，但构建一个 LFG 树库是一项耗时且昂贵的工作，尤其是对于尚无大规模覆盖 LFG 语法和词库的语言来说。不过，借助上文所述的 LFG Parsebanker，任务会变得稍微容易一些；并且 INESS 也乐于为研究和开发提供更多树库的访问。

#subsec[致谢]

感谢 Koenraad De Smedt、Stefanie Dipper、Helge Dyvik、Jonas Kuhn、Paul Meurer、Agnieszka Patejuk、Heike Zinsmeister 以及三位匿名审稿人提出的有益评论和建议。也感谢 Mary Dalrymple 的所有帮助和她无尽的耐心。

#refhead()

#refitem[Brants, Sabine, Stefanie Dipper, Peter Eisenberg, Silvia Hansen-Schirra, Esther König, Wolfgang Lezius, Christian Rohrer, George Smith & Hans Uszkoreit. 2004. TIGER: Linguistic interpretation of a German corpus. Research on Language and Computation 2(4). 597–620. DOI: 10.1007/s11168-004-7431-3.]

#refitem[Brants, Sabine, Stefanie Dipper, Silvia Hansen, Wolfgang Lezius & George Smith. 2002. The TIGER treebank. In Proceedings of the 1st Workshop on Treebanks and Linguistic Theories, 24–41.]

#refitem[Brants, Thorsten & Oliver Plaehn. 2000. Interactive corpus annotation. In Proceedings of the 2nd International Conference on Language Resources and Evaluation (LREC’00). http://www.lrec-conf.org/proceedings/lrec2000/pdf/334.pdf.]

#refitem[Butt, Miriam, Stefanie Dipper, Anette Frank & Tracy Holloway King. 1999. Writing large-scale parallel grammars for English, French and German. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’99 conference. Stanford: CSLI Publications.]

#refitem[Butt, Miriam, Helge Dyvik, Tracy Holloway King, Hiroshi Masuichi & Christian Rohrer. 2002. The Parallel Grammar Project. In John Carroll, Nelleke Oostdijk & Richard Sutcliffe (eds.), COLING-GEE ’02: Proceedings of the 2002 workshop on Grammar Engineering and Evaluation, 1–7. Taipei: Association for Computational Linguistics. DOI: 10.3115/1118783.1118786.]

#refitem[Cahill, Aoife. 2004. Parsing with automatically acquired, wide-coverage, robust, probabilistic LFG approximations. Dublin: School of Computing, Dublin City University. (Doctoral dissertation).]

#refitem[Cahill, Aoife, John T. III Maxwell, Paul Meurer, Christian Rohrer & Victoria Rosén. 2008. Speeding up LFG parsing using c-structure pruning. In COLING 2008: Proceedings of the workshop on Grammar Engineering Across Frameworks, 33–40. Manchester. DOI: 10.3115/1611546.1611551.]

#refitem[Cahill, Aoife & Andy Way. 2023. Treebank-driven parsing, translation and grammar induction using LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1125–1167. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185989.]

#refitem[Crouch, Richard, Mary Dalrymple, Ronald M. Kaplan, Tracy Holloway King, John T. III Maxwell & Paula S. Newman. 2011. XLE Documentation. Xerox Palo Alto Research Center. Palo Alto, CA. https://ling.sprachwiss.uni-konstanz.de/pages/xle/doc/xle_toc.html.]

#refitem[Dione, Cheikh M. Bamba. 2014. LFG parse disambiguation for Wolof. Journal of Language Modelling 2(1). 105–165. DOI: 10.15398/jlm.v2i1.81.]

#refitem[Dione, Cheikh M. Bamba. 2019. Clause structure, pro-drop and control in Wolof: An LFG/XLE perspective. Nordic Journal of African Studies 28(3). 1–26.]

#refitem[Dyvik, Helge, Paul Meurer, Victoria Rosén & Koenraad De Smedt. 2009. Linguistically motivated parallel parsebanks. In Marco Passarotti, Adam Przepiórkowski, Sabine Raynaud & Frank Van Eynde (eds.), Proceedings of the 8th International Workshop on Treebanks and Linguistic Theories, 71–82. Milan: EDUCatt.]

#refitem[Dyvik, Helge, Paul Meurer, Victoria Rosén, Koenraad De Smedt, Petter Haugereid, Gyri Smørdal Losnegaard, Gunn Inger Lyse & Martha Thunes. 2016. NorGramBank: A ‘deep’ treebank for Norwegian. In Nicoletta Calzolari, Khalid Choukri, Thierry Declerck, Marko Grobelnik, Bente Maegaard, Joseph Mariani, Asunción Moreno, Jan Odijk & Stelios Piperidis (eds.), Proceedings of the 10th International Conference on Language Resources and Evaluation (LREC’16), 3555–3562. Portorož. http://www.lrec-conf.org/proceedings/lrec2016/summaries/943.html.]

#refitem[Faarlund, Jan Terje, Svein Lie & Kjell Ivar Vannebo. 1997. Norsk referansegrammatikk. Oslo: Universitetsforlaget.]

#refitem[Forst, Martin. 2003. Treebank conversion – Establishing a testsuite for a broad-coverage LFG from the TIGER treebank. In Proceedings of the 4th International Workshop on Linguistically Interpreted Corpora (LINC-03) at EACL 2003, 205–216. Association for Computational Linguistics. https://www.aclweb.org/anthology/W03-2404.]

#refitem[Forst, Martin & Tracy Holloway King. 2023. Computational implementations and applications. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1083–1123. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185986.]

#refitem[Frank, Anette, Louisa Sadler, Josef van Genabith & Andy Way. 2003. From treebank resources to LFG f-structures. In Anne Abeillé (ed.), Treebanks: Building and using parsed corpora, 367–389. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-010-0201-1_21.]

#refitem[Hajič, Jan, Barbora Vidová-Hladká & Petr Pajas. 2001. The Prague Dependency Treebank: Annotation structure and support. In Proceedings of the IRCS Workshop on Linguistic Databases, 105–114. Philadelphia.]

#refitem[King, Tracy Holloway, Richard Crouch, Stefan Riezler, Mary Dalrymple & Ronald M. Kaplan. 2003. The PARC 700 Dependency Bank. In Proceedings of the 4th International Workshop on Linguistically Interpreted Corpora, held at the 10th Conference of the European Chapter of the Association for Computational Linguistics (EACL’03), 1–8. Budapest: Association for Computational Linguistics.]

#refitem[Laczkó, Tibor. 2014. Essentials of an LFG analysis of Hungarian finite sentences. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 325–345. Stanford: CSLI Publications.]

#refitem[Laczkó, Tibor, György Rákosi, Ágoston Tóth & Gábor Csernyi. 2013. Nyelvtanfejlesztés, implementálás és korpuszépítés: A HunGram 2.0 és a HG-1 Treebank legfontosabb jellemzői [Grammar development, implementation and corpus construction: Key features of HunGram 2.0 and the HG-1 Treebank]. In Attila Tanács & Veronika Vincze (eds.), IX. Magyar Számítógépes Nyelvészeti Konferencia konferenciakötete, 85–96. Szeged: JATEPress.]

#refitem[Lezius, Wolfgang. 2002. TIGERSearch – Ein Suchwerkzeug für Baumbanken. In Stephan Busemann (ed.), Proceedings der 6. Konferenz zur Verarbeitung natürlicher Sprache (KONVENS 2002). Saarbrücken.]

#refitem[Losnegaard, Gyri Smørdal, Gunn Inger Lyse, Anje Müller Gjesdal, Koenraad De Smedt, Paul Meurer & Victoria Rosén. 2013. Linking Northern European infrastructures for improving the accessibility and documentation of complex resources. In Koenraad De Smedt, Lars Borin, Krister Lindén, Bente Maegaard, Eiríkur Rögnvaldsson & Kadri Vider (eds.), Proceedings of the workshop on Nordic Language Research Infrastructure at NODALIDA 2013, May 22–24, 2013, Oslo, Norway. NEALT Proceedings Series 20 (Linköping Electronic Conference Proceedings 89), 44–59. Linköping University Electronic Press.]

#refitem[Losnegaard, Gyri Smørdal, Gunn Inger Lyse, Martha Thunes, Victoria Rosén, Koenraad De Smedt, Helge Dyvik & Paul Meurer. 2012. What we have learned from Sofie: Extending lexical and grammatical coverage in an LFG parsebank. In Jan Hajič, Koenraad De Smedt, Marko Tadić & António Branco (eds.), Proceedings of the META-RESEARCH Workshop on Advanced Treebanking at LREC’12, 69–76. Istanbul. http://www.lrec-conf.org/proceedings/lrec2012/workshops/12.LREC%202012%20Advanced%20Treebanking%20Proceedings.pdf.]

#refitem[Maxwell, John T. III & Ronald M. Kaplan. 1993. The interface between phrasal and functional constraints. Computational Linguistics 19. 571–590.]

#refitem[Meurer, Paul. 2009. A computational grammar for Georgian. In Peter Bosch, David Gabelaia & Jérôme Lang (eds.), Logic, language, and computation: 7th International Tbilisi Symposium on Logic, Language, and Computation, TbiLLC 2007, Revised selected papers (Springer Lecture Notes in Artificial Intelligence 5422), 1–15. Berlin: Springer. DOI: 10.1007/978-3-642-00665-4_1.]

#refitem[Meurer, Paul. 2012. INESS-Search: A search system for LFG (and other) treebanks. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 404–421. Stanford: CSLI Publications.]

#refitem[Meurer, Paul. 2017. From LFG structures to dependency relations. Bergen Language and Linguistics Studies 8. 183–201. DOI: 10.15845/bells.v8i1.1341.]

#refitem[Meurer, Paul. 2020. Designing efficient algorithms for querying large corpora. Oslo Studies in Language 11(2). 283–302. DOI: 10.5617/osla.8504.]

#refitem[Meurer, Paul, Helge Dyvik, Victoria Rosén, Koenraad De Smedt, Gunn Inger Lyse, Gyri Smørdal Losnegaard & Martha Thunes. 2013. The INESS treebanking infrastructure. In Stephan Oepen, Kristin Hagen & Janne Bondi Johannessen (eds.), Proceedings of the 19th Nordic Conference of Computational Linguistics (NODALIDA 2013) (Linköping Electronic Conference Proceedings), 453–458. Linköping University Electronic Press. http://www.ep.liu.se/ecp/085/043/ecp1385043.pdf.]

#refitem[Meurer, Paul, Victoria Rosén & Koenraad De Smedt. 2020. Interactive visualizations in INESS. In Miriam Butt, Annette Hautli-Janisz & Verena Lyding (eds.), LingVis: Visual analytics for linguistics, 55–85. Stanford: CSLI Publications / University of Chicago Press.]

#refitem[Øvrelid, Lilja & Petter Hohle. 2016. Universal dependencies for Norwegian. In Nicoletta Calzolari, Khalid Choukri, Thierry Declerck, Sara Goggi, Marko Grobelnik, Bente Maegaard, Joseph Mariani, Hélène Mazo, Asunción Moreno, Jan Odijk & Stelios Piperidis (eds.), Proceedings of the 10th International Conference on Language Resources and Evaluation (LREC’16), 1579–1585. Portorož: European Language Resources Association (ELRA).]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2012. Towards an LFG parser for Polish: An exercise in parasitic grammar development. In Nicoletta Calzolari, Khalid Choukri, Thierry Declerck, Mehmet Uğur Doğan, Bente Maegaard, Joseph Mariani, Asunción Moreno, Jan Odijk & Stelios Piperidis (eds.), Proceedings of the 8th International Conference on Language Resources and Evaluation (LREC’12), 3849–3852. European Language Resources Association (ELRA).]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2014. Synergistic development of grammatical resources: A valence dictionary, an LFG grammar, and an LFG structure bank for Polish. In Proceedings of the 13th International Workshop on Treebanks and Linguistic Theories (TLT13), 113–126. Department of Linguistics (SfS), University of Tübingen.]

#refitem[Pollard, Carl & Ivan A. Sag. 1994. Head-Driven Phrase Structure Grammar. Chicago: University of Chicago Press & CSLI Publications.]

#refitem[Przepiórkowski, Adam & Agnieszka Patejuk. 2020. From Lexical Functional Grammar to Enhanced Universal Dependencies: The UD-LFG treebank of Polish. Language Resources and Evaluation 54. 185–221. DOI: 10.1007/s10579-018-9433-z.]

#refitem[Rauset, Margunn, Gyri Smørdal Losnegaard, Helge Dyvik, Paul Meurer, Rune Kyrkjebø & Koenraad De Smedt. 2021. Words, words! Resources and tools for lexicography at the CLARINO Bergen Centre. Unpublished manuscript.]

#refitem[Rosén, Victoria & Koenraad De Smedt. 2022. Managing treebank data with the infrastructure for the exploration of syntax and semantics (INESS). In Andrea L. Berez-Kroeker, Bradley McDonnell, Eve Koller & Lauren B. Collister (eds.), MIT open handbook of linguistic data management (Open Handbooks in Linguistics), 499–512. Cambridge, MA: The MIT Press.]

#refitem[Rosén, Victoria, Koenraad De Smedt & Paul Meurer. 2006. Towards a toolkit linking treebanking to grammar development. In Proceedings of the 5th Workshop on Treebanks and Linguistic Theories, 55–66.]

#refitem[Rosén, Victoria, Koenraad De Smedt, Paul Meurer & Helge Dyvik. 2012. An open infrastructure for advanced treebanking. In Jan Hajič, Koenraad De Smedt, Marko Tadić & António Branco (eds.), Proceedings of the META-RESEARCH workshop on Advanced Treebanking at LREC’12, 22–29. Istanbul: European Language Resources Association (ELRA).]

#refitem[Rosén, Victoria, Helge Dyvik, Paul Meurer & Koenraad De Smedt. 2020. Creating and exploring LFG treebanks. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 328–348. Stanford: CSLI Publications.]

#refitem[Rosén, Victoria, Helge J. Jakhelln Dyvik, Paul Meurer & Koenraad De Smedt. 2017. Exploring treebanks with INESS search. Proceedings of the 21st Nordic Conference on Computational Linguistics (NoDaLiDa). Linköping Electronic Conference Proceedings 29(131). 326–329. http://www.ep.liu.se/ecp/131/048/ecp17131048.pdf.]

#refitem[Rosén, Victoria, Paul Meurer & Koenraad De Smedt. 2005. Constructing a parsed corpus with a large LFG grammar. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 371–387. Stanford: CSLI Publications.]

#refitem[Rosén, Victoria, Paul Meurer & Koenraad De Smedt. 2007. Designing and implementing discriminants for LFG grammars. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 397–417. Stanford: CSLI Publications.]

#refitem[Rosén, Victoria, Paul Meurer & Koenraad De Smedt. 2009. LFG Parsebanker: A toolkit for building and searching a treebank as a parsed corpus. In Frank Van Eynde, Anette Frank, Gertjan van Noord & Koenraad De Smedt (eds.), Proceedings of the 7th International Workshop on Treebanks and Linguistic Theories (TLT7), 127–133. Utrecht: LOT.]

#refitem[Solberg, Per Erik, Arne Skjærholt, Lilja Øvrelid, Kristin Hagen & Janne Bondi Johannessen. 2014. The Norwegian Dependency Treebank. In Nicoletta Calzolari, Khalid Choukri, Thierry Declerck, Hrafn Loftsson, Bente Maegaard, Joseph Mariani, Asunción Moreno, Jan Odijk & Stelios Piperidis (eds.), Proceedings of the 9th International Conference on Language Resources and Evaluation (LREC’14), 789–795. European Language Resources Association (ELRA).]

#refitem[Sulger, Sebastian, Miriam Butt, Tracy Holloway King, Paul Meurer, Tibor Laczkó, György Rákosi, Cheikh M. Bamba Dione, Helge Dyvik, Victoria Rosén, Koenraad De Smedt, Agnieszka Patejuk, Özlem Çetinoglu, I Wayan Arka & Meladel Mistica. 2013. ParGramBank: The ParGram parallel treebank. In Proceedings of the 51st annual meeting of the Association for Computational Linguistics, vol. 1, 550–560. Sofia: Association for Computational Linguistics. https://www.aclweb.org/anthology/P13-1054.pdf.]

#refitem[Tesnière, Lucien. 1959. Éléments de syntaxe structurale. Paris: Klincksieck.]

#refitem[Zinsmeister, Heike, Jonas Kuhn & Stefanie Dipper. 2002. TIGER transfer — Utilizing LFG parses for treebank annotation. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’02 conference, 427–447. Stanford: CSLI Publications.]
