#import "../style.typ": *
// ============================================================
//  前言
// ============================================================
#{ counter(heading).update(0) }
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[前言]

多臂赌博机的研究迄今已有近一个世纪。诚然，早期研究颇多曲折，但如今已有一个庞大的学术群体，每年发表数百篇论文。赌博机算法也正逐步进入工业界的实际应用，尤其是在数据唾手可得、唯有自动化才能扩展规模的在线平台上。

我们原本希望写一本包罗万象的书，但如今的文献实在浩如烟海，许多专题不得不舍弃。最终，我们定下一个较为谦逊的目标：让读者具备足够的专业知识，能够自行研读专门的文献，并把现有算法改造以适用于自己的应用。后一点尤为重要。理论中的问题是相似的，而每一种应用都各不相同。打算应用赌博机算法的从业者，需要理解理论中的哪些假设至关重要，以及当假设改变时该如何修改算法。我们希望本书能够提供这种理解。

凡本书涵盖的内容，都有一定的深度。本书侧重于赌博机问题算法的数学分析，但它并非传统数学教材那样“引理—证明—定理—更多引理”的写法。我们花了很大力气，把设计算法的指导原则和分析算法时的直觉都写进来。许多算法还附有经验演示，以进一步帮助建立直觉。

我们假定读者熟悉基础分析与微积分，并掌握一定的线性代数。本书使用测度论概率论的记号，但并不依赖任何深刻的结果。我们专门安排了一章来介绍这些记号，并为我们所需的基本结果提供直观解释。作为测度论的导引，这一章有些特别：它着重说明除了通常的技术性理由之外，为什么要使用 σ-代数。我们希望能借此让读者相信，测度论是一件重要而直观的工具。有些章节用到信息论和凸分析中的技巧，我们也各用一小章加以介绍。

大多数章节都不长，一个下午便可读完，或用作一次讲座的内容。书中有些部分的内容其实并不真正关于赌博机。熟悉相关领域的读者可以跳过，必要时再回头查阅。这些部分标有（　），因为这是“跳跳袋鼠斯基皮”要跳过的东西#footnote[灵感来自托尔的岳祖父约翰·狄龙（John Dillon）[Anderson et al., 1977]。]。同样的标记也用于那些对初学者有用、但可能过于专门的信息。后面的部分不会在很大程度上依赖这些章节。大多数章末都附有一组注记和习⁠题，意在深化直觉，并突显各小节之间以及它们与文献之间的联系。本前言末尾有一张记号表。

#subhead[致谢]

我们受惠于众多合作者，也深感荣幸——你们人数太多，难以一一列名。阿尔伯塔大学、印第安纳大学和 DeepMind 都为我们提供了卓越的工作环境，并支持本书的完成。本书从大量朋友与同事的精心校阅中获益良多。你们辛勤工作之后，若书中仍混入了错误，我们深表歉意。按字母顺序，他们是：Aaditya Ramdas、Abbas Mehrabian、Aditya Gopalan、Ambuj Tewari、András György、Arnoud den Boer、Branislav Kveton、Brendan Patch、Chao Tao、Chao Qin、Christoph Dann、Claire Vernade、David Janz、Emilie Kaufmann、Eugene Ji、Gellért Weisz、Gergely Neu、Johannes Kirschner、Julian Zimmert、Kwang-Sung Jun、Lalit Jain、Laurent Orseau、Marcus Hutter、Michal Valko、Omar Rivasplata、Pierre Menard、Ramana Kumar、Roman Pogodin、Ronald Ortner、Ronan Fruit、Ruihao Zhu、Shuai Li、Toshiyuki Tanaka、Wei Chen、Yoan Russac、Yufei Yi 和 Zhu Xiaohu。我们尤其感谢 Gábor Balázs 与 Wouter Koolen，他们几乎通读了全书。感谢 Lauren Cowels 与剑桥大学出版社为我们的校阅者提供免费赠书、容忍延期，并支持本书以免费 PDF 形式发布。Réka Szepesvári 负责把我们小学时代的一些插图整理成如今这般精美的模样。最后，我们的家人忍受了无数个埋头编辑的周末，以及一次又一次“圣诞节前一定搞完”的空头承诺。Rosina 和 Beáta，这回是真的搞完了！
