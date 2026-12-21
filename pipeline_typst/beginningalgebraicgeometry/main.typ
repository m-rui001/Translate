// 代数几何初阶
// Beginning in Algebraic Geometry
// Emily Clader, Dustin Ross
// Undergraduate Texts in Mathematics, Springer, 2025
// 中文翻译：坟头草
#import "style.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#set document(
  title: "代数几何初阶",
  author: ("Emily Clader", "Dustin Ross", "坟头草（译）"),
)

#show: book

// ---------- 封面 ----------
#page(numbering: none, margin: (x: 2cm, top: 2.2cm, bottom: 2cm))[
  #v(1.1cm)
  #align(center)[
    #text(size: 9.5pt, fill: luma(110), tracking: 0.22em)[UNDERGRADUATE TEXTS IN MATHEMATICS]
    #v(0.7cm)
    #text(size: 11pt, fill: luma(90), font: "Times New Roman")[Beginning in Algebraic Geometry]
    #v(0.25cm)
    #text(size: 29pt, weight: "bold", font: ("Noto Sans SC", "Times New Roman"))[代数几何初阶]
    #v(0.55cm)
    #line(length: 42%, stroke: 0.7pt + luma(150))
    #v(0.45cm)
    #text(size: 13.5pt, font: "Times New Roman")[Emily Clader　·　Dustin Ross]
  ]
  #v(0.9cm)
  #align(center, canvas({
    import draw: *
    set-style(stroke: (thickness: 0.8pt))
    // 代数曲线与坐标轴示意（封面装饰）
    let axes = 2.4
    line((-axes, 0), (axes, 0), stroke: (paint: luma(120), thickness: 0.6pt), mark: (end: "stealth", scale: 0.5))
    line((0, -1.55), (0, 1.85), stroke: (paint: luma(120), thickness: 0.6pt), mark: (end: "stealth", scale: 0.5))
    let para = range(61).map(i => {
      let x = -1.75 + 3.5 * i / 60
      (x, -1.15 + x * x * 0.42)
    })
    line(..para, stroke: (paint: rgb("#1f6fb2"), thickness: 1.5pt))
    let circ = range(73).map(i => {
      let t = 2 * calc.pi * i / 72
      (0.45 + 0.85 * calc.cos(t), 0.62 + 0.42 * calc.sin(t))
    })
    line(..circ, close: true, stroke: (paint: rgb("#c0392b"), thickness: 1.3pt))
    let cub = range(61).map(i => {
      let t = -1.42 + 2.84 * i / 60
      let y2 = t * t * t - t * t
      (t - 0.55, if y2 >= 0 { -0.25 + 0.3 * calc.sqrt(y2) } else { -0.25 })
    })
    line(..cub, stroke: (paint: rgb("#0f6b5c"), thickness: 1.2pt))
    for p in ((0, -1.15), (1, -0.73), (0.45, 1.04)) {
      circle(p, radius: 0.045, fill: rgb("#c0392b"), stroke: none)
    }
  }))
  #v(1.2cm)
  #align(center)[
    #text(size: 12pt)[坟头草　译]
    #v(0.35cm)
    #text(size: 9pt, fill: luma(105))[Springer　·　Undergraduate Texts in Mathematics　·　2025]
  ]
  #v(1fr)
  #align(center, text(size: 8.5pt, fill: luma(125))[
    原著以 Creative Commons Attribution-NonCommercial 4.0 International 许可发布；本译本供学习与研究使用。
  ])
]

// ---------- 版权与许可 ----------
#page(numbering: none)[
  #v(1fr)
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(size: 9.2pt)[
    *书名*　代数几何初阶

    *原书名*　Beginning in Algebraic Geometry

    *作者*　Emily Clader, Dustin Ross

    *丛书*　Undergraduate Texts in Mathematics

    *出版*　Springer Nature Switzerland AG, 2025

    *原著 DOI*　10.1007/978-3-031-88819-9

    *中文翻译*　坟头草

    #v(0.5em)
    原著 © The Author(s) 2025，以 Creative Commons Attribution-NonCommercial 4.0 International License 许可开放获取。
    本中文译本基于同一许可发布，仅供学习与研究使用。

    #v(0.5em)
    封面与全书示意图由译者重绘或据原著排版。
  ]
  #v(1fr)
  #align(center, text(size: 8.5pt, fill: luma(120))[译本排版：Typst 0.15.1])
]

// ---------- 前置部分（罗马数字页码） ----------
#set page(numbering: "i")
#counter(page).update(1)

#chapter[前言]

#block(width: 86%, above: 0.9em, below: 1.0em,
  inset: (x: 10pt, y: 8pt), stroke: (left: 1.2pt + luma(170)), {
    set par(first-line-indent: 0pt, leading: 0.78em)
    set text(size: 9.8pt)
    [The first fear\
    being drowning, the\
    ship's first shape\
    was a raft, which\
    was hard to unflatten\
    after that didn't\
    happen...
    #v(0.2em)
    #align(right)[— Kay Ryan, “We're Building the Ship as We Sail It”]]
  })

代数几何——广义地说，是对多项式方程的几何研究——如今已渗透到现代数学的几乎每一个角落。20 世纪下半叶，这门学科在 Alexander Grothendieck 等人的工作推动下发生了革命性的变化；此后，代数几何逐渐获得了一种名声：它是一台近乎神话般强大、却只有入门者才能驾驭的机器。许多优美的著作努力降低这道门槛，帮助只具备一些交换代数和拓扑学基础的学生，看见代数几何抽象背后的几何直觉。

然而，仍有一批学习者尚未真正推开这门学科的大门：对他们来说，抽象代数的概念还是一种新的语言——他们接触过，但还没有完全内化。有些人或许坚持认为，熟悉商环、模和代数等概念是学习代数几何的前提；但我们相信，通过观察这些概念在几何语境中的体现，它们可以得到强化——在某些情况下甚至可以被首次引入。除了让更多学生进入代数几何的殿堂之外，这一视角还有一个优点：它让学习代数的学生把注意力从任意环的广阔世界收束到多项式环这一更聚焦的环境；在多项式环中，许多概念性态更好，也更具有直觉上的动机。

我们写这本书，在很大程度上正是为了这些学习者。我们的目标读者已经学过一门抽象代数入门课程，因此“环”和“理想”这样的词对他们是有意义的。不过，我们的目标读者也是人：例如，即使接触过商环的定义，也未必能自如地在“陪集的集合”与“令其等于零”这两种视角之间切换。我们力求随着几何叙事的推进，逐步而自然地培养读者运用代数概念的能力。

另一方面，我们也期待这本书对代数基础更扎实、渴望学习代数几何基础的学生有所裨益。虽然本书引入的许多代数思想对这样的学生来说未必新鲜，但我们相信，在几何语境中重温并巩固这些思想将是一项值得的努力。

#unnumhead[预备知识]

如果你学过线性代数和抽象代数的本科课程，并且愿意深入思考、慢慢阅读，那么你就具备了从本书中学习的条件。我们将不加定义地使用一些代数词汇：环、整环、域、环同态。另一些在代数几何发展中特别核心的环论概念，例如多项式环和理想，会在第 0 章中仔细定义；我们建议所有读者，尤其是那些不确定自己代数背景是否足够的读者，先浏览这一章。关于线性代数，有时我们需要对矩阵有一定计算上的熟悉——包括行列式、秩和零化度的基本性质——也期待读者熟悉有限维向量空间，包括张成、线性无关、基、维数和线性映射等概念。线性代数中更高级的主题，例如对偶空间和张量积，将在需要时展开。

我们一个显著地没有假定的预备知识是拓扑学背景。尚未接触拓扑学的读者会发现，在本书第一部分（仿射代数几何）中他们并不处于劣势，尽管我们偶尔会向有拓扑背景的读者提及一些联系。在第二部分（射影代数几何）中，拓扑学术语将不可避免，因此我们会在需要时介绍相关背景。即使这一部分也旨在让没有拓扑背景的学生能够读懂；不过我们承认，学过一门拓扑学课程肯定会使本书最后两章更容易消化。

#unnumhead[如何使用本书]

这是一本以叙事驱动的书，因此应当按顺序阅读。话虽如此，其中有一些部分可以自然地拆分出来，以组成所需长度的课程。特别地，一门只关注仿射代数几何的课程，可以在一个学期内合理地覆盖第 0—8 章的大部分内容。另一方面，一门希望更快到达射影簇的课程，可以跳过仿射代数几何中的高级主题（第 6—8 章，关于维数、光滑性和乘积），直接进入第 9—11 章。对于代数背景更强的学生，也可以在一个学期内快速略读一些纯代数内容，从而覆盖全书。

尽管本书具有叙事风格，但学生不应因此误以为它可以像小说一样阅读。你应当准备好拿着铅笔阅读，频繁停下来推敲细节和例子。你的目标是在小尺度理解与大尺度理解之间取得微妙的平衡：既能熟练地进行细致计算，又能始终把握概念主线。衡量这一目标是否达成的最好方式，是尝试向同伴清晰而简洁地讲解所学内容。

说到这一点，我们应当提到，本书适用于多种不同的学习情境。我们见过它被成功地用于独立学习，尤其是多名学生定期见面、共同讨论材料并解决问题的情形。它也可以用于翻转课堂，让学生通过课外阅读学习至少一部分内容。即使是完全独立的自主学习，我们也期待本书能发挥作用，特别是对那些准备修读更高级的代数几何课程、而该课程假定学生已熟悉簇的学生。

我们努力写出一本既适合本科生、也适合没有受过代数几何训练的在职数学家的书。我们希望本书能降低进入这一优美学科的门槛，向各个层次的学生和从业者敞开大门，让他们接触到代数几何的严格基础。

#unnumhead[风格选择]

为了写出我们认为尽可能易读的文本，我们在风格和内容上做了许多选择。我们在记号上几乎到了苛刻一致的程度；例如，我们用字母表末尾的字母表示变量，用字母表开头的字母表示这些变量的取值，因此由 $y = x^2$ 定义的 $RR^2$ 中的抛物线由满足 $b = a^2$ 的实数对 $(a, b)$ 组成。这一选择源于我们的个人经验：对于背景较少的学生，记号的一致往往有助于理解当前的抽象风格。不过我们也认识到，死板的一致最终必须让位于直觉的灵活性；我们试图让这两种极端之间的过渡在全书进程中平滑地发生。

在内容方面，我们做出的一个显著决定使本书不同于许多其他代数几何入门教材：在引入射影语境之前，我们相当完整地发展了仿射簇的理论。这一进路把代数与几何的相互作用置于中心——这种相互作用在仿射情形最为突出——从而把最基础的代数发展与研究射影簇和拟射影簇所需的更几何、更拓扑的概念分离开来。不过，正如前面提到的，如果读者特别渴望熟悉射影簇，也可以很容易地选择更早跳到第二部分。

为了写出一本篇幅合理的本科教材，我们抵制了把所有喜爱的主题都塞进书页的诱惑，并选择以拟射影簇作为全书的结尾，距离层、抽象簇和概形理论仅一步之遥。本书绝非代数几何的全面参考书；尽管一些专家可能不同意我们的取舍，我们已尽力营造一条连贯的叙事，涵盖我们认为严格代数簇基础的核心内容。学完本书后，学生将在拟射影簇的框架中建立坚实的基础，并能从中汲取工具与直觉，用于专题研究或现代代数几何更抽象的环境。为了帮助后续学习，我们在书末写了一篇尾声，提出若干最自然的下一步方向。

#chapter[致谢]

在学习和讲授代数几何乃至一般数学的过程中，我们受益于许多老师，在此深表感激。尤其要感谢 Bill Fulton 和 Jeff Achter，我们师从他们迈出代数几何研究的第一步；还要感谢我们的导师 Yongbin Ruan 和 Renzo Cavalieri，他们指导我们学会运用这些概念并自由探索。我们受到许多既有著作的启发，特别是 Shafarevich [8]、Smith 等人 [10] 以及 Vakil [11] 的著作。我们从 Sheldon Axler 那里学到了大量关于写作、排版和出版一本书的知识；感谢他在这方面的指导，以及对早期书稿的细致反馈。还要感谢 Springer 的 Elizabeth Loew 和 Brian Treadway 的编辑与文字校对工作。我们的许多早期读者是旧金山州立大学的学生，他们的意见非常宝贵；特别感谢 Nitan Avivi-Stuhl、Tracy Camacho、Paul Carmody、Alvaro Cornejo、Ernestina DaCosta、Jupiter Davis、Jason Meintjes、Cesar Meza、Anastasia Nathanson、Lauren Nowak、Patrick O'Melveny 和 Ian Wallace 的敏锐眼光与慷慨反馈。我们还感谢 Swarthmore 学院的 Linda Chen 及其学生，他们试用了本书前几章的草稿并发现了许多笔误。我们感谢美国国家科学基金会的慷慨支持；本书的写作部分得到 NSF 资助 DMS–1810969、DMS–2137060、DMS–2001439 和 DMS–2302024 的支持。

最后，感谢 Maya Ross Clader 容忍拥有两位代数几何学家作为父母的不便；你无疑是我们最伟大的合作。

#v(0.6em)
#align(right)[
  Emily Clader\
  Dustin Ross\
  旧金山，2025 年
]

#chapter[记号与约定]

#bullist((
  [所有环均为含幺交换环，幺元记为 $1$。],
  [$R$ 与 $S$ 表示环。],
  [所有环同态 $phi: R -> S$ 都满足 $phi(1) = 1$。],
  [$K$ 表示域；自第 1 章之后，假定 $K$ 代数闭。],
  [对一般环不假定 $1 != 0$，但对整环（以及域）假定 $1 != 0$。],
  [$ZZ, QQ, RR, CC$ 分别表示整数集、有理数集、实数集和复数集。],
  [$NN = {0, 1, 2, 3, dots}$ 表示自然数集。],
  [$ZZ_+ = {1, 2, 3, dots}$ 表示正整数集。],
))

// ---------- 目录 ----------
#pagebreak(weak: true)
#outline(title: [目录], depth: 2, indent: auto)

// ---------- 正文（阿拉伯数字页码，从 1 开始） ----------
#pagebreak(weak: true)
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch00.typ"

#partpage[第一部分　仿射代数几何]

#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"

#partpage[第二部分　射影代数几何]

#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"

#include "chapters/coda.typ"
#include "chapters/index.typ"
#include "chapters/bib.typ"
