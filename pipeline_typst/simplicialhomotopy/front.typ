#import "../coverkit.typ": cover-page-kit
#import "template.typ": *
#import "figures/intro_figs.typ": *

#cover-page-kit((
  layout: "dark", motif: "mesh", seed: 4,
  bg: rgb("#0a1b2c"), deep: rgb("#0a1b2c"), panel: rgb("#12283d"), ink: rgb("#ffffff"), subink: rgb("#a9c4d8"), accent: rgb("#5ec8e0"), accent2: rgb("#f0b24a"), m1: rgb("#5ec8e0"), m2: rgb("#f0b24a"), m3: rgb("#12283d"),
  size: 42pt,
  series: "SPRINGER · GRADUATE TEXTS",
  title: ("单纯与树状", "同伦理论"),
  orig: "Simplicial and Dendroidal Homotopy Theory",
  tags: "代数拓扑 · 单纯集 · 树状集 · 同伦论",
  authors: "Gijs Heuts　Ieke Moerdijk　著",
  authors_orig: "Springer · 2022",
  pub: "Springer　·　2022",
  foot: "开放获取 · CC BY 4.0",
))
#title-page()

// ---------- 版权与丛书页 ----------
#page(numbering: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.2cm)
  #text(size: 9.5pt, fill: luma(60))[
    *Ergebnisse der Mathematik und ihrer Grenzgebiete*，第 3 辑 / *A Series of Modern Surveys in Mathematics*，第 75 卷
    \
    丛书主编：L. Ambrosio，V. Baladi，G.-M. Greuel，M. Gromov，G. Huisken，J. Jost，J. Kollár，G. Laumon，U. Tillmann，D. B. Zagier
  ]
  #v(1.2em)
  #line(length: 100%, stroke: 0.5pt + rule-gray)
  #v(1.4em)
  #text(size: 10pt)[
    Gijs Heuts　Ieke Moerdijk
    \
    乌得勒支大学数学研究所（Mathematical Institute, Utrecht University），荷兰乌得勒支
  ]
  #v(1.4em)
  #text(size: 9.4pt)[
    ISSN 0071-1136　　 ISSN 2197-5655（电子版）
    \
    ISBN 978-3-031-10446-6　　 ISBN 978-3-031-10447-3（电子书）
    \
    https://doi.org/10.1007/978-3-031-10447-3
    \
    数学学科分类（2020）：18M75, 18N40, 18N50, 18N55, 18N60, 18N70, 55P48, 55U10, 55U35
  ]
  #v(1.4em)
  #text(size: 9.2pt)[
    © 2022 作者及编辑（如适用）。本书为开放获取出版物。
    \
    本书以 Creative Commons Attribution 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）授权，允许以任何媒介或格式使用、共享、改编与分发，只要适当地注明原作者与来源、提供知识共享许可协议的链接并说明是否作出修改。
    \
    本书中的图片或其他第三方材料均包含在本书的知识共享许可协议内，除非在材料的致谢说明中另有指明。若某材料未包含在本书的知识共享许可协议内，且您的预期用途不在法定允许范围之内，则须向权利人另行取得许可。
    \
    本书出版时采用的商标、服务标识与商品名称均为通用描述性名称，即使其不带明确标识，也不意味着不受相关法律保护。
    \
    本 Springer 专著由 Springer Nature 出版，注册地为 One New York Plaza, New York, NY 10004, U.S.A.
    \
    中文译本由坟头草翻译，供学习与研究使用。
  ]
]

// ---------- 献词 ----------
#page(numbering: none)[
  #set par(first-line-indent: 0pt)
  #v(5.5cm)
  #align(center)[
    #text(size: 13pt, style: "italic")[谨以此书纪念]
    #v(0.6em)
    #text(size: 13pt, style: "italic")[Michael Boardman 与 Rainer Vogt]
  ]
]

// ---------- 前言 ----------
#pagebreak(weak: true)
#set page(numbering: "i")
#counter(page).update(1)
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[前言]
#v(-0.3em)
#block(below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(font: "Times New Roman", size: 10.2pt, fill: luma(112))[Preface]
  #v(0.25em)
  #line(length: 100%, stroke: 0.9pt + accent2)
]

本书的目的是系统阐述树状集（dendroidal set）与树状空间（dendroidal space）的理论，以及它们与拓扑操作子、无穷环路空间之间的关系。在第一部分中，我们力求完整地介绍树状集的基本理论，并强调其与单纯集理论的类比。因此，对单纯集尚不熟悉的读者，也可以把本书当作单纯集理论的入门教材，只需着重阅读第 2 章与第 5 章；已经熟悉单纯集的读者则可以从第 1 章直接跳到第 3、4、6 章来学习树状集。为方便这些不同的阅读方式，单纯集部分与树状集部分在论证上会有一定程度的重复。

树状集在非常精确的意义上是单纯集理论的推广，而这种推广带来了若干新的现象。最主要的一点是：单纯集由线性序来索引，而线性序没有自同构；树状集却由树来索引，而树拥有大量自同构。另一个新现象是：单纯集上的笛卡尔积可以推广为树状集上的张量积，而对这一张量积的研究需要仔细分析树的洗牌（shuffle）。这两点解释了为什么树状集理论会涉及相当多的组合内容。读者可以在命题 4.26 与引理 6.24 的证明（例如）中找到这一现象的很好例证。

在第一部分中，单纯集与树状集的同伦性质只出现在相对初等的层面上；但许多读者会意识到，这些内容在很大程度上是为研究单纯集范畴与树状集范畴上的 Quillen 模型范畴结构做准备。在本书第二部分中，我们证明若干此类结构的存在性：其中，我们建立了单纯集的 Kan–Quillen 模型结构（刻画空间的同伦理论）、单纯集的 Joyal 模型结构（刻画无穷范畴的同伦理论），以及树状集的操作子模型结构（刻画无穷操作子的同伦理论）。在第三部分中，我们发展树状空间的同伦理论。我们先给出两章一般性内容，分别讲述 Reedy 模型结构与左 Bousfield 局部化理论；然后把这一般理论应用于树状空间范畴上的若干模型结构，并说明它们与树状集相应同伦理论的关系。在单纯情形，这一关系特化为 Joyal 模型结构与 Rezk 完全 Segal 空间理论之间的等价。随后，我们探讨树状集与树状空间的同伦理论同拓扑操作子或单纯操作子的同伦理论、以及此类操作子的代数同伦理论之间的关系。

本书的目标是给出一个相当自足的阐述，并清晰地展示单纯理论与树状理论之间的平行与差异。为此，我们也介绍了一些早期文献中已经涵盖的材料（例如单纯集的基本内容）。我们的叙述方式经过剪裁以适应自身需要，并且我们觉得，在若干情形下它比现有文献中的处理更为简练。每一章末尾都有一小节历史注记，指出所介绍材料的主要来源，并给出相关文献的线索。

本书展开树状集与树状空间理论的基础。我们并未试图涵盖文献中出现的该理论的全部变体与应用，而会在尾声（Epilogue）中向读者指出一些进一步的发展与应用。

我们对这一理论的理解得益于与许多同事的讨论与合作，其中特别要提及 Clemens Berger、Thomas Blom、Pedro Boavida、Hongyi Chu、Denis-Charles Cisinski、Javier Gutierrez、Rune Haugseng、Vladimir Hinich、Eric Hoffbeck、Jacob Lurie、Thomas Nikolaus，以及第二作者从前的博士生 Miguel Barata、Matija Basic、Giovanni Caviglia、Peter James、Andor Lukács、Joost Nuiten 与 Ittay Weiss。

我们于 2015 年开始撰写本书，并感谢在这一过程中支持我们的众多机构。本书许多章节的初稿是在 2018 年我们访问剑桥艾萨克·牛顿研究所（Isaac Newton Institute）主题项目“Homotopy Harnessing Higher structures”期间写成的；感谢该研究所的热情接待与优良工作条件。此外，我们感谢各自的接待机构：哥本哈根大学、哈佛大学、拉德堡德大学、谢菲尔德大学与乌得勒支大学。我们感谢荷兰科学研究组织（NWO）通过项目“Lie algebras and periodic spaces in homotopy theory”（项目编号 016-VENI-192-186）以及 Moerdijk 的 Spinoza 奖（项目编号 SPI 61-638）给予的支持，并感谢欧洲研究理事会通过课题“Chromatic homotopy theory of spaces”（编号 950048）给予的支持。

读者不难看出，我们深深受益于 Michael Boardman 与 Rainer Vogt 的工作。令人遗憾的是，两人都在本书写作期间辞世，谨以此书纪念他们。

// ---------- 引言 ----------
#pagebreak(weak: true)
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[引言]
#v(-0.3em)
#block(below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(font: "Times New Roman", size: 10.2pt, fill: luma(112))[Introduction]
  #v(0.25em)
  #line(length: 100%, stroke: 0.9pt + accent2)
]

单纯集是由自然数——更确切地说，是由所有 $n >= 0$ 的线性序 $0 <= 1 <= dots.c <= n$——来索引的一族集合，其间的映射对应于线性序之间的单调映射。单纯集可以视为编码一个拓扑空间之构造的方式，即所谓单纯集的几何实现。有了这一实现，就可以用单纯集作为空间的模型来发展拓扑空间同伦理论的大部分（即便不是全部）内容；Kan、Curtis、Moore、May 等人在 1950 与 1960 年代的工作已经令人信服地表明了这一点。关于这一早期发展的优秀阐释可参见 May [111]、Gabriel 与 Zisman [61] 以及 Lamotke [101]，而 Goerss 与 Jardine [69] 的著作则提供了更现代的视角。单纯理论如今在数学中被广泛使用，不仅在拓扑学中占据中心地位，也在现代代数几何的诸多方面发挥核心作用，例如 Illusie [89]、Friedlander [59]、Artin 与 Mazur [6]，以及晚近关于概形的动机同伦理论 [119]。

单纯集理论与范畴理论之间存在密切联系。任何（小）范畴都定义了一个单纯集，称为该范畴的神经（nerve）。通过这种方式，只需取神经的几何实现，就可以把范畴看作产生一个拓扑空间，称为该范畴的分类空间（classifying space）。这一观点导出了许多从拓扑学借来的范畴不变量，如同伦群与上同调群，并且在许多方面极为有用，例如在 Quillen [126] 所开创的高等 K 理论发展中。

然而，从范畴论的观点看，分类空间的构造跨出了相当大的一步，因为它遗忘了范畴中箭头的方向。其后果是许多范畴具有同伦等价的实现；例如，任何一对伴随函子都会给出分类空间的同伦等价。而在编码范畴神经的单纯集中，箭头的方向仍然保留着。这就引出了如下问题：是否存在一种更精细的单纯集“同伦理论”，对范畴的神经保留更多范畴性质；在此同伦理论中，两个范畴之间的等价对应于单纯集之间一种新的同伦等价？Joyal 与 Lurie 已经表明，确实可以发展出这种更精细的单纯集同伦理论，它被称为拟范畴（quasi-category）或无穷范畴（∞-category）理论。

操作子可以视为范畴的推广。在范畴中，箭头从一个源到一个靶；而在操作子中，箭头——在此语境下通常称为操作（operation）——从有限多个源（或“输入”）指向一个靶（或“输出”）。因此，范畴中箭头的复合结构可以由线性序描述：

#figplain(cetz-intro-linear()) <intro-linear>
#block(above: -0.6em, below: 0.6em, width: 88%)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[#text(size: 9pt, fill: luma(60))[由线性序编码的复合结构]]
]

而操作子的复合结构则需要有根树而非线性序：

#figplain(cetz-intro-tree()) <intro-tree>
#block(above: -0.6em, below: 0.6em, width: 88%)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[#text(size: 9pt, fill: luma(60))[由有根树编码的复合结构]]
]

这里第一幅图应解释为以 $0, dots.c, n$ 为对象（用边表示）的范畴：每当 $i <= j$ 时有唯一态射 $i -> j$（图中顶点表示生成态射 $i -> i+1$）。注意这种用边与顶点作图的方式与通常描绘范畴和线性序的约定是对偶的；这样做是为了预先配合我们将为操作子绘制的图形。事实上，第二幅图表示一个操作子，其对象（或颜色）为 $a, dots.c, f$，生成操作为 $p : (b, c, d) -> e$ 与 $q : (a, e) -> f$。

操作子最初源于理解拓扑中迭代环路空间的结构，以及环路复合（或双环路空间中的“环路之环路”复合等等）所涉及的高阶结合律。更具体地说，操作子通过一个结构所涉及的全部操作以及这些操作所有可能复合之间成立的全部等式，来描述一种特定类型的代数结构。$n$ 重环路空间的代数结构，可以非常高效而优雅地描述为某个特定操作子——即小 $n$-方块操作子（operad of little $n$-cubes）——上的代数结构。这种研究迭代环路空间的方法可追溯到 Stasheff [135]、Boardman 与 Vogt [21] 以及 May [112]，并构成操作子理论的起源。后来人们逐渐认识到，操作子在数学的许多其他分支中也扮演着重要角色。例如，带边曲面模空间构成一个操作子，在拓扑场论中起着重要作用 [67]；操作子出现在几何群论中，用于借助“外空间”（outer space）分析自由群的同调 [44]；它们在结合代数的形变理论、控制此类形变的 Hochschild 复形的精确结构 [100]，以及为各类代数的 Koszul 对偶发展一般理论 [68, 65, 104] 中，都起着本质性的作用。

由于操作子理论显然是把范畴理论从单个输入推广到多个输入，树状集理论便是在为单纯集理论寻找类似推广的过程中产生的，从而补全了下面的方形：

#figplain(cetz-intro-square())

本书的目标是证明这样的理论确实存在，并描述其主要发展。我们按几个部分组织全书，以反映上述理论同单纯集、操作子与同伦理论的联系。

在第一部分中，我们的目标是详细解释树状集范畴的基本性质，强调它与单纯集、操作子及代数的关系，而把更高级的同伦论内容留待后面。第 1 章回顾操作子理论的主要概念并给出若干例子。第 2 章介绍单纯集理论，只假定读者对基本范畴语言（范畴、函子、极限与余极限、伴随等）有所了解。接着第 3 章引入树状集，并说明单纯集理论的许多方面如何推广到树状集。正如范畴的神经是单纯集的重要例子，操作子的神经是树状集的主要例子之一。这一阶段主要的新特点是：由于树存在非平凡自同构，并非每个树状集都像单纯集那样具有良好的骨架滤过（skeletal filtration）。这促使我们引入树状集的规范（normal）性质。该性质用树的自同构群来定义：要求这些自同构群自由地作用在规范树状集上。例如，操作子的神经是规范树状集，当且仅当对称群自由地作用在该操作子上（这时称该操作子是 $Sigma$-自由的）。规范树状集比任意的树状集性质好得多，特别是它们确实具有良好定义的骨架滤过概念。这里值得记住的一个有用的类比是：在一般树状集之中，规范树状集所起的作用类似于拓扑空间中的 CW 复形。

在第 5 章与第 6 章中，我们讨论单纯集与树状集的纤维化。我们先发展单纯理论，详细处理 Kan 纤维化的概念——它是单纯集经典同伦理论的核心——以及内纤维化、左纤维化与右纤维化等较弱的概念——它们出现在单纯集的“范畴”同伦理论中。第 6 章是第 5 章的镜像，对树状集范畴处理类似的纤维化类型。虽然单纯理论与树状理论在一般范畴论特征上非常相似，但二者在细节上差异很大，原因既在于树的自同构所引起的组合问题，也在于笛卡尔积的地位被树状集上更精细的张量积所取代。为了牢固掌握这些张量积的运算，我们首先在第 4 章讨论它们。第 5 章与第 6 章的组织与取材，在很大程度上受这样一个需要的驱动：为第二部分用 Quillen 模型范畴结构讨论单纯集与树状集的同伦理论奠定基础。

第二部分始于第 7 章，它对模型范畴理论作自足的介绍。第 8 章随后建立单纯集范畴上两个最重要的模型结构例子，即描述无穷范畴同伦理论的 Joyal（或范畴）模型结构，以及描述 Kan 复形同伦理论的 Kan–Quillen 模型结构。后者是模型结构最原始的例子之一，其重要意义很大程度上来自这样一个事实：在适当意义上，它等价于拓扑空间范畴上某个标准的模型结构。我们建立这些模型结构的方式与文献中常见的处理有所不同，并强调论证的初等性。在第 9 章中，我们把第 8 章的技术推广，建立树状集范畴上的操作子模型结构，它描述无穷操作子的同伦理论。随后我们研究两个变体，即协变模型结构与 Picard 模型结构。在本书后面的部分中，我们将把前者与给定无穷操作子的代数的同伦理论联系起来，把后者与无穷环路空间的同伦理论联系起来。

在本书的第三部分中，我们发展单纯空间与树状空间（而非单纯集与树状集）的同伦理论。它从两章相当一般性的内容开始。第 10 章处理给定小范畴上空间图表的同伦理论，特别关注 Reedy 模型结构，并包含一些在伦伦余极限（homotopy colimit）理论中的应用。第 11 章发展适合我们需要的左 Bousfield 局部化理论；其中一个关键成分是模型范畴中对象之间“映射空间”的一般概念，它依赖于上一章 Reedy 模型结构的构造。在第 12 章中，我们发展树状 Segal 空间与完备化的概念；它推广了 Rezk 的（单纯）Segal 空间理论，并为无穷操作子的同伦理论提供了又一个模型。第 13 章把左纤维化的概念推广到树状空间的情形，并证明它们为操作子上代数的同伦理论提供了一个模型。在最后的第 14 章中，我们建立树状集（或树状空间）与单纯（或拓扑）操作子之间的同伦理论等价。

我们再次强调，本书也可以用作单纯集同伦理论的自足入门。第 2 章的写法使其能够作为该理论的独立初步介绍，随后是讨论纤维化的第 5 章与对单纯集同伦理论作独立自足处理、然后再推广到树状情形的第 8 章。关于树状空间的第 12 章还包含独立的 12.7 节，说明我们的结果如何特化为 Rezk 的（完全）Segal 空间理论。

// ---------- 如何使用本书 ----------
#pagebreak(weak: true)
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[如何使用本书]
#v(-0.3em)
#block(below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(font: "Times New Roman", size: 10.2pt, fill: luma(112))[How to Use This Book]
  #v(0.25em)
  #line(length: 100%, stroke: 0.9pt + accent2)
]

本书全面介绍树状集与树状空间的理论，但可以按不同方式阅读，下面列出若干路线。特别地，我们强调本书也可用作单纯集理论的自足入门，包括 Kan–Quillen 模型结构（刻画“经典”同伦理论）与 Joyal 模型结构（刻画无穷范畴的同伦理论）。

本书第一部分讲述单纯集与树状集的基本理论，可以拆分如下：

#figplain(cetz-intro-read1())

我们把第 2 章中单纯集基本定义与构造阐述为第 3 章相应树状集材料的导引。类似地，第 5 章对单纯集各种 Kan 条件的处理（许多读者对此应当熟悉）可以作为第 6 章更复杂树状集材料的入门，正如上面虚线箭头所示。读者会注意到，第 6 章的部分结果用到了第 5 章的结论。

本书后面的部分发展单纯集与树状集（以及空间）的同伦理论。我们使用以下各章发展的 Quillen 模型范畴形式体系：

#figplain(cetz-intro-read2())

自足的第 7 章包含基本定义、构造与例子；第 10 章描述空间图表的同伦理论；最后第 11 章处理（余）单纯分解与左 Bousfield 局部化理论。熟悉这些材料的读者可以跳过这几章，在需要时再回头查阅；另一方面，这三章也可以用作模型范畴的自足入门，或许还可以补充第 8 章中单纯集或拓扑空间语境下的例子。

#figplain(cetz-intro-read3())

本书的核心是发展单纯对象与树状对象的同伦理论。希望学习 Joyal 模型结构但已熟悉单纯集与模型范畴基础的读者，可以直接从第 8 章读起，并在需要时回查第 5 章。树状集的同伦理论在第 9 章中展开，树状空间的同伦理论在第 12 章中展开。第 13 章解释如何用树状空间来模拟操作子与无穷操作子上的代数。最后的第 14 章最终解释树状对象如何作为操作子的模型。

#toc-page()
#pagebreak(weak: true)
#counter(page).update(1)
#set page(numbering: "1")
