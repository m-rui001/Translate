#import "style.typ": *

#heading(level: 1, numbering: none)[前言]

形式证明助手是一类设计用来帮助用户完成计算机检查之证明的软件。我们通常称它们为证明助手（proof assistant）或交互式定理证明器（interactive theorem prover），不过一位沮丧的学生曾造出“防证明的野兽”（proof-preventing beasts）这个说法，而语音识别软件偶尔会把“theorem prover”听成“fear improver”。请引以为戒。

#heading(level: 2, numbering: none)[严格证明与形式证明]

交互式定理证明有自己的一套术语，先从“证明”这个概念说起。*形式证明*（formal proof）是用某种逻辑形式语言表达的逻辑论证。在此语境下，“形式的”意为“逻辑的”或“基于逻辑的”。逻辑学家——即研究逻辑的数学家——早在其出现之前几十年就已经在纸上进行形式证明了，但如今形式证明几乎总是借助证明助手来完成。

与之相对，*非形式证明*（informal proof）就是数学家通常所说的证明。它们往往写在 LaTeX 中或黑板上，也被称为“纸笔证明”。其详细程度可以相差很大，而“显然”“易见”“不失一般性”之类的说法把一部分证明负担推给了读者。*严格证明*（rigorous proof）则是一种非常详细的非形式证明。

证明助手的主要优势在于：它们使用精确的逻辑，帮助人们发展出高度可信、毫不含糊的数学陈述之证明。它们可以用来证明任意高深的结果，远远超出玩具例子和逻辑谜题。形式证明还有助于学生理解什么才构成有效的定义或有效的证明。引用 Scott Aaronson 的话：#footnote[https://www.scottaaronson.com/teaching.pdf]

#pad(left: 2em)[#quote(block: true)[
  我至今仍记得自己不得不批改成百上千份试卷，学生们一上来就假定待证的东西，或者一页接一页地写满胡言乱语，指望在这一团乱麻中的某个地方碰巧说对点什么。
]]

当我们发展一个新理论时，形式证明能帮助我们探索它。在我们推广、重构或以其他方式修改一个已有证明时，它们很有用，就像编译器帮助我们开发正确的程序一样。它们提供了很高的可信度，使别人更容易审查。此外，形式证明还可以成为经过验证的计算工具（例如经过验证的计算机代数系统）的基础。

#heading(level: 2, numbering: none)[成功案例]

数学和计算机科学中已经有不少证明助手成功应用的案例。数学形式化方面的一些里程碑成果包括：Gonthier 等人对四色定理的证明 [6]，Gonthier 等人对奇阶定理的证明 [7]，Hales 等人对开普勒猜想的证明 [10]，以及 Buzzard 等人对完美空间（perfectoid spaces）的定义 [4]。这一领域最早的工作是 Nicolaas de Bruijn 及其同事从 1960 年代起在一个名为 AUTOMATH 的系统中完成的。#footnote[https://www.win.tue.nl/automath/]

包括 AMD [26] 和 Intel [11] 在内的一些公司一直在使用证明助手验证其设计。在学术界，一些里程碑包括操作系统内核 seL4 [14] 和 CertiKOS [9] 的验证，以及经过验证的编译器 CompCert [17]、JinjaThreads [20] 和 CakeML [16] 的开发。

#heading(level: 2, numbering: none)[证明助手]

世界各地正在开发或使用的证明助手有很多。下面按逻辑基础列出其中主要的一些：

- 集合论：Isabelle/ZF、Metamath、Mizar；
- 简单类型论：HOL4、HOL Light、Isabelle/HOL、PVS；
- 依赖类型论：Agda、Lean、Matita、Rocq（旧称 Coq）；
- 类 Lisp 的一阶逻辑：ACL2。

关于证明助手和交互式定理证明的历史，我们推荐阅读 Harrison、Urban 和 Wiedijk 那篇信息量很大的章节 [12]。

#heading(level: 2, numbering: none)[Lean]

Lean 是由 Leonardo de Moura（Amazon Web Services）自 2012 年起主要开发的一款证明助手。它的数学库 mathlib 最初在 Jeremy Avigad（Carnegie Mellon University）的领导下开发，如今由 Lean 用户社区维护并进一步扩展 [21]。#footnote[https://github.com/leanprover-community/mathlib4]

本指南使用 Lean 版本 v4.24.0、mathlib 修订号 f897ebcf72cd16f8，以及少量扩展；这些扩展收集在一个名为 LoVelib 的小库中。#footnote[https://github.com/lean-forward/logical_verification_2026/raw/main/lean/LoVe/LoVelib.lean] 尽管它仍是一个研究项目，尚有一些粗糙之处，但 Lean 适合用于教授交互式定理证明，理由如下：

- 它具有一种极具表达力且非常有趣的逻辑，基于归纳构造演算（calculus of inductive constructions），这是一种依赖类型论。
- 它加入了经典公理和商类型，因此可用于验证数学。
- 它包含一个方便元编程框架，可用来编写自定义的证明自动化。
- 它通过 Visual Studio Code 插件提供了现代用户界面。
- 它有可读性很强且相当完整的文档。
- 它是开源的。

Lean 的核心库只包含基本的定义和工具。更多能力由 mathlib 提供。尽管名字叫 mathlib，它并不只是一个数学库；它还像现代证明助手所期望的那样，在 Lean 核心库之上提供了大量自动化。

#heading(level: 2, numbering: none)[关于本指南]

本指南最初是作为阿姆斯特丹自由大学（Vrije Universiteit Amsterdam）硕士课程“逻辑验证”（Logical Verification，简称 LoVe）的配套教材而设计的。它的首要目标是教授交互式定理证明。Lean 只是手段，而非目的本身。因此，本指南并不是一份全面的 Lean 教程——若要系统学习，我们推荐 *Theorem Proving in Lean 4* [13]。本指南也不能代替做练习和作业。定理证明不是一项观赏性运动；只有亲自动手才能学会。

具体而言，本指南旨在让你：

- 学习交互式定理证明的基本理论与技术；
- 学会如何把逻辑作为一种精确语言来为系统建模并陈述关于系统的性质；
- 熟悉证明助手成功应用的一些领域，例如函数式编程、命令式编程语言的语义以及数学；
- 培养能应用于更大项目（无论是个人项目、硕士或博士研究，还是工业界项目）的实践技能；
- 感到自己能够迁移到另一个证明助手并运用所学；
- 对领域有足够的理解，从而开始阅读发表在 Certified Programs and Proofs（CPP）、Interactive Theorem Proving（ITP）等国际会议或 *Journal of Automated Reasoning*（JAR）等期刊上的相关科学论文。

掌握好 Lean 之后，迁移到另一个基于依赖类型论的证明助手（如 Agda 或 Rocq），或者基于简单类型论的证明助手（如 HOL4 或 Isabelle/HOL），应该会很容易。

本指南有一个重要特点，与 Knuth 的 TeXbook [15] 相同：它并不总是说真话。为了简化阐述，书中会对 Lean 作出一些基本但错误的断言。其中大多数会在后面的章节中加以纠正。和 Knuth 一样，我们认为：“这种故意说谎的技巧实际上会让你更容易学会这些思想。一旦你理解了一条简单却错误的规则，再补上它的例外就不难了。”

与本指南配套的 Lean 文件可以在一个公开仓库中找到。#footnote[https://github.com/lean-forward/logical_verification_2026] 文件的命名方案与本指南的章节对应；因此，`LoVe07_EffectfulProgramming_Demo.lean` 是与第 7 章（“副作用编程”）相关的主文件，供课堂讲解；`LoVe07_EffectfulProgramming_ExerciseSheet.lean` 是练习单，而 `LoVe07_EffectfulProgramming_HomeworkSheet.lean` 是作业单。

我们非常感谢 *Theorem Proving in Lean 4* [13] 和 *Concrete Semantics: With Isabelle/HOL* [23] 的作者们，他们教会了我们 Lean 以及编程语言语义。他们许多思想都出现在本指南中。

我们感谢 Robert Lewis 和 Assia Mahboubi 对本指南组织方式与重点提出的有益意见。我们感谢 Kiran Gopinathan 和 Ilya Sergey 分享第 2 章脚注 3 所述轶事，并允许我们进一步传播。我们感谢 Daniel Fabian 设计了本指南首个针对平板电脑优化的版本。我们感谢 Paul Chisholm 撰写了配套 Lean 文件中的一些注释。我们感谢 Pietro Monticone 在 Lean 和 mathlib 演化过程中帮助保持 Lean 文件不过时。我们感谢 Moritz Roos 完成了一个关于实数的证明，它现在已收入第 14 章相关的主 Lean 文件。我们感谢 Henrik Böving 对指南配套 Lean 文件提出的意见。我们感谢 Mark Summerfield 提出的许多文字建议。最后，我们感谢 Fabian Axer Avila、Chris Bailey、Kevin Buzzard、Paul Chisholm、Dominique Danco、Raufs Dunamalijevs、Wan Fokkink、Lina Gerlach、Alexandra Graß、Robert Lewis、Alexandre Rademaker、Antonius Danny Reyes、Robert Schütz、Kristina Sojakova、Patrick Thomas、Balazs Toth、Huub Vromen、Floris Westerman、Wijnand van Woerkom 和 Yiming Xu 报告他们在本指南早期版本中发现的笔误以及一些更严重的错误。如果你发现本文中的错误，请告知通讯作者。#footnote[Jasmin Blanchette（#raw("jasmin.blanchette@ifi.lmu.de")）]

#heading(level: 2, numbering: none)[特殊符号]

在本指南中，我们假定你使用 Visual Studio Code 及其“lean4”扩展来编辑 `.lean` 文件。Visual Studio Code 允许你输入反斜杠 `\` 后跟一个 ASCII 标识符来输入 Unicode 符号。例如，输入 `\->`、`\fo` 或 `\in`，然后按 Tab 键或空格键，就可以输入 `→`、`∀` 或 `∈`。我们会自由使用这些记号。为方便查阅，下面列出本指南中使用的主要非 ASCII 符号，以及每个符号的一种 ASCII 表示。在 Visual Studio Code 中按住 Control 或 Command 键并把鼠标悬停在符号上，可以看到输入该符号的不同方式。

#figure(
  table(
    columns: 6,
    align: left + horizon,
    stroke: none,
    inset: (x: 5pt, y: 3pt),
    [¬ `\not`], [∧ `\and`], [∨ `\or`], [→ `\->`], [↔ `\<->`], [∀ `\fo`],
    [∃ `\ex`], [≤ `\<=`], [≥ `\>=`], [≠ `\neq`], [≈ `\~~`], [× `\x`],
    [◦ `\circ`], [∅ `\empty`], [∪ `\union`], [∩ `\intersect`], [∈ `\in`], [⇃ `\downleftharpoon`],
    [○ `\bigcirc`], [← `\<-`], [↦ `\mapsto`], [⇒ `\=>`], [⟹ `\==>`], [⟦ `\[[`],
    [⟧ `\]]`], [· `\.`], [α `\a`], [β `\b`], [γ `\g`], [ε `\e`],
    [σ `\s`], [0 `\0`], [1 `\1`], [2 `\2`], [3 `\3`], [4 `\4`],
    [5 `\5`], [6 `\6`], [7 `\7`], [8 `\8`], [9 `\9`], [],
  ),
  caption: none,
)
