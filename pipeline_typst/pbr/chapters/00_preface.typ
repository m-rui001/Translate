// Preface
#import "../cetz_figs.typ": *
= 前言

#emph[\[正如\]其他知识应当向想要学习和理解的人开放一样，程序源代码是程序员向前辈学习这门技艺的唯一途径。难以想象剧作家不允许其他剧作家阅读自己的剧本，\[或\]在剧场演出时甚至禁止他们做笔记。同样，任何优秀的作者都博览群书，正如每个学习写作的孩子，其阅读量是写作量的数百倍。然而，程序员却被期望独自发明字母表并学会撰写长篇小说。除非下一代程序员能够接触前人积累的知识与信息，否则编程就无法成长和进步。] ——Erik Naggum

渲染是计算机图形学的基本组成部分。在最高的抽象层面上，渲染是将三维场景的描述转换为图像的过程。动画、几何建模、纹理以及计算机图形学其他领域的算法，都必须将其结果通过某种渲染过程处理，才能在图像中呈现出来。渲染已无处不在；从电影到游戏乃至更广的领域，它为创意表达、娱乐和可视化开辟了新的前沿。

在本领域的早期，渲染研究集中于解决一些基本问题，例如确定哪些物体从给定视点可见。随着这些问题找到了有效的解决方案，以及得益于图形学其他领域的持续进步，更丰富、更逼真的场景描述成为可能，现代渲染已发展为融合了众多学科思想的研究领域，包括物理学与天体物理学、天文学、生物学、心理学与感知研究，以及纯数学和应用数学。渲染的跨学科特性正是它如此引人入胜的原因之一。

本书通过一个完整渲染系统的带注释源代码，介绍了一系列现代渲染算法。本书中几乎所有的图像，包括封面上的那幅，都是由这套软件渲染的。生成这些图像所涉及的全部算法都在本书中得到了描述。该系统 #raw("pbrt") 采用一种称为#emph[文学编程]的编程方法编写，将描述系统的文字与实现系统的源代码交织在一起。我们相信，文学编程方法是介绍计算机图形学乃至整个计算机科学思想的一种宝贵方式。算法的许多微妙之处往往在实现之前并不清晰或被隐藏起来，因此查看实际的实现是深入理解算法细节的好方法。事实上，我们相信，以这种方式深入理解若干精心挑选的算法，比浅尝辄止地了解大量算法，能为进一步学习计算机图形学打下更好的基础。

除了阐明算法在实践中如何实现之外，在一个完整且非平凡的软件系统背景下呈现这些算法，还使我们能够探讨中型渲染系统设计与实现中的诸多问题。渲染系统基本抽象与接口的设计对实现的优雅性以及日后扩展的能力都有重大影响，然而这一设计空间中的种种权衡却很少被讨论。

#raw("pbrt") 和本书内容完全聚焦于#emph[照片级真实感渲染]（photorealistic rendering）。它可以被定义为生成与相机拍摄的照片难以区分的图像这一任务，也可以被定义为生成能从人类观察者那里唤起与观看真实场景相同反应的图像这一任务。聚焦于照片级真实感有许多理由。照片级真实感的图像对电影特效至关重要，因为计算机生成的影像常常必须与真实世界的镜头无缝混合。在计算机游戏这类所有影像都是合成的应用中，照片级真实感是让观察者忘记自己正在观看一个实际并不存在的环境的有效工具。最后，照片级真实感为评估渲染系统输出的质量提供了一个相当明确的度量标准。

=== 读者对象

本书主要面向三类读者。第一类是研究生或高年级本科计算机图形学课程的学生。本书假定读者已具备大学入门课程水平的计算机图形学知识，不过某些关键概念（如基本向量几何与变换）将在本书中予以回顾。对于没有接触过数万行源代码程序的读者，文学编程风格为应对这种复杂性提供了一个平缓的入门途径。我们特别注重解释系统中一些关键接口和抽象背后的设计考量，以便让这些读者理解系统为何以这种方式组织。

第二类读者是计算机图形学领域的高年级研究生和研究人员。对于从事渲染研究的人来说，本书提供了对该领域的广泛介绍，而 #raw("pbrt") 的源代码则提供了一个可供构建（或至少可以借用部分源代码）的基础。对于从事计算机图形学其他方向研究的人来说，我们相信对渲染的透彻理解会是有益的背景知识。

最后一类读者是业界的软件开发者。虽然本书中的许多基本思想对这类读者来说并不陌生，但以文学编程风格呈现的算法讲解或许能带来新的视角。#raw("pbrt") 还包含许多算法经过精心设计并调试的实现，这些算法要正确实现颇具挑战性；它们对经验丰富的渲染从业者应尤其有价值。我们希望，深入探究一个完整且非平凡渲染系统的某种特定组织方式，也能引发这类读者的思考。

=== 概述与目标

#raw("pbrt") 基于#emph[光线追踪]（ray-tracing）算法。光线追踪是一种优雅的技术，其起源可追溯到透镜制造；卡尔·弗里德里希·高斯（Carl Friedrich Gauß）在 19 世纪就曾手工对穿过透镜的光线进行追迹。计算机上的光线追踪算法会追踪无穷细的光线穿过场景的路径，直到它们与某个表面相交。这种方法为求出从任意特定位置和方向看到的第一个可见物体提供了一种简单途径，并成为许多渲染算法的基础。

#raw("pbrt") 的设计与实现主要围绕三个目标展开：它应当#emph[完整]，应当#emph[具有示范性]，并且应当#emph[基于物理]。

完整性意味着该系统不应缺少高质量商业渲染系统所具备的关键特性。具体而言，抗锯齿、鲁棒性、数值精度以及高效渲染复杂场景的能力等重要的实际问题，都应得到充分解决。从系统设计之初就考虑这些问题非常重要，因为这些特性可能会对系统的所有组件产生微妙的影响，而且在实现的后期再将它们补充进系统往往相当困难。

第二个目标意味着，我们努力审慎地选择算法、数据结构和渲染技术，同时兼顾可读性与清晰性。由于阅读本系统实现的读者会比其他渲染系统更多，我们尽量选择所了解的最优雅的算法，并尽可能出色地实现它们。这一目标还要求系统足够小，以便一个人能够完整地理解它。我们采用可扩展的架构来实现 #raw("pbrt")：系统核心由一组精心设计的接口类构成，而尽可能多的具体功能则放在这些接口的实现中。因此，读者无须理解所有具体实现，就能掌握系统的基本结构。这样既便于深入研究感兴趣的部分，也便于跳过其他内容，同时不会忽视系统各部分是如何组合在一起的。

完整性与示范性这两个目标之间存在矛盾。实现并描述每一种可能有用的技术，不仅会使本书篇幅过长，也会使系统对大多数读者而言复杂得难以承受。当 #raw("pbrt") 缺少某项特别有用的功能时，我们便努力设计一种架构，使该功能能够在不改变系统整体设计的情况下加入。

基于物理的渲染，其基础是物理定律及其数学表达。#raw("pbrt") 的设计宗旨是：对于它所计算的量以及所实现的算法，采用正确的物理单位和概念。#raw("pbrt") 力求计算出#emph[物理上正确]的图像；这些图像准确反映真实世界中对应场景的照明情况。#footnote[当然，任何物理过程的计算机模拟都需要审慎选择近似方法，在保真度要求与计算效率之间进行权衡。关于 #raw("pbrt") 中所作选择的进一步讨论，请参见第 1.2 节。] 采用物理基础的一个优势在于，它为程序正确性提供了明确的标准：对于一些简单场景，预期结果可以用闭式解算出；如果 #raw("pbrt") 没有计算出相同的结果，我们就知道实现中一定存在错误。同样，如果 #raw("pbrt") 中不同的基于物理的光照算法对同一场景给出不同结果，或者 #raw("pbrt") 与另一个基于物理的渲染器给出的结果不同，那么其中必然有一方存在错误。最后，我们认为这种基于物理的渲染方法很有价值，因为它足够严谨。当某项具体计算应如何进行尚不明确时，物理学能够给出答案，从而保证结果的一致性。

与上述三个目标相比，效率的优先级较低。由于渲染系统生成一幅图像时通常要运行数分钟乃至数小时，效率显然很重要。不过，我们主要关注的是#emph[算法层面]的效率，而非底层代码优化。在某些情况下，显而易见的微优化要让位于清晰且组织良好的代码，尽管我们确实花了一些精力来优化系统中计算最集中的部分。

在介绍 #raw("pbrt") 并讨论其实现的过程中，我们希望能传授一些从多年渲染研究与开发中积累的宝贵经验。编写一个优秀的渲染器，远不只是把一组快速算法串联起来；让系统同时具备灵活性与鲁棒性是一项困难的任务。当加入更多几何体或光源，或者当复杂度的任何其他维度受到考验时，系统的性能都必须能够平稳退化。

开发一个能够应对所有这些问题的系统，回报是巨大的——编写一个新的渲染器，或为现有渲染器添加一项新功能，并用它创作出以前无法生成的图像，这是一件非常令人愉快的事。撰写本书最根本的目标，是让更广泛的读者获得这样的机会。我们鼓励读者在阅读本书的过程中使用该系统渲染 #raw("pbrt") 软件发行版中的示例场景。每章末尾的练习会提出一些系统修改建议，帮助读者厘清系统的内部工作原理；其中还包含一些更复杂的项目，引导读者通过添加新功能来扩展系统。

本书的网站位于 pbrt.org。该网站包含指向 #raw("pbrt") 源代码的链接、可下载并用 #raw("pbrt") 渲染的场景、错误跟踪器以及勘误表。文中若有未列入勘误表的错误，可发送电子邮件至 #emph[authors\@pbrt.org] 报告。我们非常重视您的反馈！

=== 第一版与第二版之间的变更

从本书第一版于 2004 年出版，到第二版于 2010 年出版，其间过去了六年。在此期间，本书售出了数千册，#raw("pbrt") 软件也从本书的网站被下载了数千次。#raw("pbrt") 的用户群向我们提供了大量反馈与鼓励，而我们使用该系统的经验也指导了许多决策，这些决策体现在第一版所介绍的 #raw("pbrt") 版本与第二版版本之间的变更中。除修复大量错误外，我们还进行了几项重大的设计改动与功能增强：

- #emph[移除插件架构：]#raw("pbrt") 的第一版采用运行时插件架构，动态加载形状、光源、积分器、相机等场景对象的实现代码。这种方式允许用户在不重新编译整个渲染系统的情况下扩展 #raw("pbrt") 的新对象类型（例如新的形状图元）。这一方案起初看似优雅，但它使支持 #raw("pbrt") 跨多平台的工作变得复杂，也让调试更加困难。它真正带来的唯一新使用场景（#raw("pbrt") 的纯二进制发行版或二进制插件）实际上与我们的教学和开源目标背道而驰。因此，本版中移除了插件架构。

- #emph[移除图像处理管线：]#raw("pbrt") 的第一版提供了色调映射接口，可将高动态范围（HDR）浮点输出图像直接转换为用于显示的低动态范围 TIFF 图像。这一功能在 2004 年是合理的，因为当时对 HDR 图像的支持还很稀少。然而到了 2010 年，数字摄影技术的进步已使 HDR 图像变得司空见惯。尽管色调映射的理论与实践优雅且值得学习，我们还是决定让新版专注于图像生成的过程，而略过图像显示这一主题。有兴趣的读者可参阅 Reinhard 等人（2010）撰写的著作，以获得对 HDR 图像显示过程全面而现代的论述。

- #emph[任务并行：]多核架构已无处不在，我们认为如果 #raw("pbrt") 不能扩展到本地可用的核心数量，它将失去现实意义。我们也希望本书中记录的并行编程实现细节能帮助图形程序员理解编写可扩展并行代码时的一些微妙之处与复杂性。

- #emph[适用于“生产级”渲染：]#raw("pbrt") 的第一版纯粹是作为教学工具和渲染研究的垫脚石而设计的。事实上，我们在准备第一版时做出了许多与生产环境使用相悖的决定，例如对基于图像的光照支持有限、不支持运动模糊，以及光子映射实现在复杂光照下不够稳健。随着对这些特性支持的极大改进，以及对次表面散射和 Metropolis 光传输的支持，我们认为到第二版时，#raw("pbrt") 已更加适合渲染复杂环境的高质量图像。



=== 第二版与第三版之间的变化

又过了六年，是时候更新和扩展本书以及 #raw("pbrt") 系统了。我们继续从读者和用户的经验中学习，以更好地理解哪些主题最有价值。此外，渲染研究也在快速推进；本书的许多部分都需要更新以反映当前的最佳实践。我们在多个方面做出了重大改进：

- #emph[双向光传输：]#raw("pbrt") 的第三版增加了双向路径追踪器，包括对体积光传输的完整支持，以及用于路径加权的多重重要性采样。一个全新的 Metropolis 光传输积分器复用了双向路径追踪器的组件，使该算法的实现尤为简洁。

- #emph[次表面散射：]许多物体的外观——尤其是皮肤和半透明物体——是次表面光传输的结果。我们在第二版中的次表面散射实现反映的是 2000 年代初的技术水平；我们彻底更新了 BSSRDF 模型和次表面光传输算法，以反映此后十年研究所取得的进展。

- #emph[数值稳健的求交：]几何光线求交计算中浮点舍入误差的影响一直是光线追踪领域的长期难题：它们可能导致微小的误差遍布整幅图像。我们专注于这一问题，推导出了保守（但紧凑）的误差界，使我们的实现比以往的渲染系统对此问题更加稳健。

- #emph[参与介质的表示：]我们显著改进了系统中散射介质的描述与表示方式；这使得嵌套散射介质能够获得更精确的结果。一种新的采样技术实现了非均匀介质的无偏渲染，并能与系统的其他部分干净利落地集成。

- #emph[实测材质：]本版增加了一种新技术，使用稀疏频率空间基来表示和求值实测材质。这种方法非常便利，因为它允许精确的重要性采样，而这在上一版所用的表示方式下是无法实现的。

- #emph[光子映射：]光子映射算法的一个重大进展是出现了无需将所有光子存储在内存中的变体。我们用基于随机渐进光子映射的实现替换了 #raw("pbrt") 原有的光子映射算法，它能高效地渲染许多困难的光传输效果。

- #emph[样本生成算法：]渲染算法中用于数值积分的样本值分布对最终结果质量的影响大得惊人。我们彻底更新了对这一主题的论述，比以往更深入地介绍了新方法和高效的实现技术。



系统的许多其他部分也得到了改进和更新，以反映该领域的进展：对微表面反射模型的论述更加深入，并配备了更好的采样技术；新增了用于建模头发和其他精细几何的“曲线”图元；还提供了一个模拟真实镜头系统的新相机模型。在全书中，我们做了大量较小的修改，以更清晰地解释和阐明 #raw("pbrt") 这类基于物理的渲染系统中的关键概念。

=== 第三版与第四版之间的变化

渲染算法的创新毫无放缓的迹象，因此我们在 2019 年开始专注于本书第四版的编写。不仅几乎每一章都有大量新增内容，我们还更新了章节顺序和概念的引入顺序，将蒙特卡洛积分和路径追踪的基本思想提到前面，而不是留到最后。

系统中改进尤为显著的功能包括：

- #emph[体积散射：]我们将模拟参与介质散射的算法更新到了业界最先进的水平，增加了对发射体积的支持、对密度变化体积的高效采样，以及对彩色介质（散射属性随波长变化）的稳健支持。

- #emph[光谱渲染：]我们已彻底摒弃在光照计算中使用 RGB 颜色；#raw("pbrt") 现在完全基于波长相关光谱分布的采样来进行光照计算。这种方法不仅比使用 RGB 更符合物理实际，还使 #raw("pbrt") 能够准确模拟色散等效应。

- #emph[反射模型：]我们对 BSDF 和反射模型基础内容的论述进行了大幅修订，并扩充了所涵盖的 BSDF 类型，其中包括一种能够准确模拟头发反射的模型，以及另一种模拟分层材料散射的模型。实测 BRDF 采用了一种新的方法，能够表示种类繁多的材料反射光谱。

- #emph[光源采样：]我们不仅改进了在单个光源上采样点的算法，使其更符合当前的技术水平，本版还增加了对#emph[多光源采样]的支持。通过精心设计采样，每次只对少数几个光源进行采样，即可高效渲染包含成千上万乃至数百万个光源的场景。

- #emph[GPU 渲染：]此版本的 #raw("pbrt") 增加了对 GPU 渲染的支持，其光线追踪性能可达到 CPU 的 10–100 倍。我们的实现方式使书中介绍的几乎所有代码都能同时在 CPU 和 GPU 上运行，因此，与 GPU 相关的问题可以集中放在第 15 章讨论。



该系统还进行了许多其他改进和扩展，包括一种新的双线性面片形状、对蒙特卡洛积分核心的样本生成算法所作的多项更新、支持在每个像素输出有关可见表面几何信息和反射属性的辅助信息，以及对系统所作的更多细节改进。

=== 致谢

Pat Hanrahan 对本书的贡献远非我们所能尽述；我们对他深怀感激。他不知疲倦地倡导清晰的接口，并力求在整个系统中找到恰当的抽象方式；他对渲染的理解及其研究方法深刻影响了系统的设计。他愿意在斯坦福大学的渲染课程中使用 #raw("pbrt") 和本书手稿，这给了我们极大的帮助，尤其是在本书尚处于十分粗糙的早期阶段；在此过程中，他持续提出的反馈对于将本书完善至当前状态至关重要。最后，Pat 帮助在斯坦福图形实验室汇聚起的一群人，以及他所营造的开放环境，共同造就了一个令人振奋、富有启发且成果丰硕的环境。Matt 和 Greg 都觉得自己曾身处其中是莫大的荣幸。

我们感谢 1999 年至 2004 年间在斯坦福大学和弗吉尼亚大学课程中使用本书早期草稿的众多学生。这些学生就本书和 #raw("pbrt") 提供了大量反馈。这些课程的助教尤其值得提及：斯坦福大学的 Tim Purcell、Mike Cammarano、Ian Buck 和 Ren Ng，以及弗吉尼亚大学的 Nolan Goodnight。这些课程中有不少学生提出了格外宝贵的反馈，并发送了错误报告和修复方案；我们特别要感谢 Evan Parker 和 Phil Beatty。本书手稿的草稿还曾用于 Bill Mark 和 Don Fussell 在得克萨斯大学奥斯汀分校开设的课程，以及 Raghu Machiraju 在俄亥俄州立大学开设的课程；他们的反馈极其宝贵。我们也感谢他们勇于在系统仍在编辑和修订时便将其纳入自己的课程。

Matt Pharr 感谢在渲染相关工作中结识的同事与合作者。他们不仅使他学到良多，也深刻影响了他编写渲染器的方式以及他对该领域的理解。特别感谢 Craig Kolb，他免费公开的 #raw("rayshade") 光线追踪系统源代码为 Matt 早期的计算机图形学教育奠定了基石；也感谢 Eric Veach，他同样慷慨地付出了自己的时间和专业知识。还要感谢 Doug Shult 和 Stan Eisenstat，分别在高中和大学期间为 Matt 提供了数学与计算机科学方面的重要启蒙；最重要的是感谢 Matt 的父母，感谢他们给予的教育以及一路上持续不断的鼓励。最后，感谢 NVIDIA 支持本书第一版和最新版的前期编写工作；在 NVIDIA，感谢 Nick Triantos 和 Jayant Kolhe 在第一版编写工作的最后阶段给予支持，也感谢 Aaron Lefohn、David Luebke 和 Bill Dally 支持第四版的相关工作。

Greg Humphreys 非常感谢他在普林斯顿大学读本科时所有包容他的教授和助教。许多人鼓励了他对图形学的兴趣，特别是 Michael Cohen、David Dobkin、Adam Finkelstein、Michael Cox、Gordon Stoll、Patrick Min 和 Dan Wallach。Doug Clark、Steve Lyon 和 Andy Wolfe 还指导过各种异想天开的独立研究项目，而且一次也没有嘲笑过他。有一次，在一次关于为期一年的机器人项目的组会上，Steve Lyon 被惹恼了，大声喊道：“别再告诉我为什么做不到了，赶紧想办法把它做出来！”——这是一堂即兴的课，令他永生难忘。Greg 大一结束后的那个暑假（甚至还没开始），Eric Ristad 就解雇了他这名暑期研究助理，把他塞给了毫不知情的 Pat Hanrahan，由此开启了一段跨越 10 年、横跨美国东西海岸的指导关系。最后，Dave Hanson 让 Greg 认识到，文学化编程是一种出色的工作方式，而计算机编程可以是一门优美而精妙的艺术。

2004 年，Wenzel Jakob 还在读本科时，#raw("pbrt") 的第一版寄到了他手中，这让他兴奋不已。不用说，这对他的职业生涯产生了持久影响——因此，Wenzel 首先想感谢各位合著者邀请他参与本书第三版和第四版的编写。Wenzel 非常感激 Steve Marschner，他在康奈尔大学度过充实五年并攻读博士学位期间，Steve 是他的导师。Steve 带领他进入研究领域，并始终是他不断获得灵感的源泉。Wenzel 也感谢图形学小组其他成员所给予的指导，以及他们营造的富有启发性的研究环境，其中包括 Kavita Bala、Doug James 和 Bruce Walter。Wenzel 与 Olga Sorkine Hornung 共度了一段美好的博士后时光，是她带领他进入几何处理领域。Olga 支持 Wenzel 参与本书第三版的工作，他对此深表感谢。

我们特别要感谢那些通读了全部草稿的审阅者；在书稿进展的各个阶段，他们都提出了富有洞见且具有建设性的反馈。感谢 Ian Ashdown、Per Christensen、Doug Epps、Dan Goldman、Eric Haines、Erik Reinhard、Pete Shirley、Peter-Pike Sloan、Greg Ward 以及众多匿名审阅者，他们为本书第一版和第二版提供了反馈。对于第二版，感谢 Janne Kontkanen、Bill Mark、Nelson Max 和 Eric Tabellion。对于第四版，我们非常感谢 Thomas Müller 和 Per Christensen，他们提供了大量反馈，切实改进了最终版本。

许多专家慷慨地向我们讲解了他们工作中的细微之处，并引导我们采用最佳实践。对于第一版和第二版，我们还要感谢 Don Mitchell，他帮助我们理解了采样与重建的某些细节；感谢 Thomas Kollig 和 Alexander Keller，他们讲解了低差异采样的精妙之处；感谢 Christer Ericson，他对改进我们的 kd-tree 实现提出了许多建议；感谢 Christophe Hery 和 Eugene d’Eon 帮助我们理解次表面散射的细微之处。

对于第三版，我们特别要感谢 Leo Grünschloß 审阅了我们的采样章节；感谢 Alexander Keller 对该章节主题的建议；感谢 Eric Heitz 在微表面细节方面提供了大量帮助，并审阅了我们关于该主题的文字；感谢 Thiago Ize 对浮点误差部分进行了全面审阅；感谢 Tom van Bussel 报告了我们 BSSRDF 代码中的若干错误；感谢 Ralf Habel 审阅了我们的 BSSRDF 文字；感谢 Toshiya Hachisuka 和 Anton Kaplanyan 对我们的光传输章节进行了大量审阅并提出了意见。

对于第四版，感谢 Alejandro Conty Estevez 审阅了我们对多光源采样的处理；感谢 Eugene d’Eon、Bailey Miller 和 Jan Novák 对体积散射章节的评论；感谢 Eric Haines、Simon Kallweit、Martin Stich 和 Carsten Wächter 审阅了 GPU 渲染章节；感谢 Karl Li 对多个章节的反馈；感谢 Tzu-Mao Li 审阅了我们关于逆向渲染与可微渲染的讨论；感谢 Fabrice Rousselle 对机器学习与渲染方面的反馈；感谢 Gurprit Singh 对我们关于蒙特卡洛积分的傅里叶分析讨论的评论。我们也非常感谢 Jeppe Revall Frisvad 对 #raw("pbrt") 在此前版本中反射模型处理部分提出的大量意见和建议。

对于本版中 #raw("pbrt") 实现的改进，感谢 Pierre Moreau 在调试 #raw("pbrt") 的 Windows GPU 支持方面付出的努力，感谢 Jim Price——他不仅发现并修复了 #raw("pbrt") 源代码早期发布版中的大量缺陷，还贡献了一种比我们最初实现更好的色散体积介质表示方法。我们也非常感谢 Weta Digital 的 Anders Langlands 和 Luca Fascione 提供了他们的 #emph[PhysLight] 系统的实现，该系统已被整合进 #raw("pbrt") 的 #raw("PixelSensor") 类和光源实现中。

许多人报告了此前版本正文中的错误或 #raw("pbrt") 中的缺陷。我们特别要感谢 Solomon Boulos、Stephen Chenney、Per Christensen、John Danks、Mike Day、Kevin Egan、Volodymyr Kachurovskyi、Kostya Smolenskiy、Ke Xu 和 Arek Zimny，他们的反馈尤为丰富。

对于他们的建议和缺陷报告，我们还要感谢 Rachit Agrawal、Frederick Akalin、Thomas de Bodt、Mark Bolstad、Brian Budge、Jonathon Cai、Bryan Catanzaro、Tzu-Chieh Chang、Mark Colbert、Yunjian Ding、Tao Du、Marcos Fajardo、Shaohua Fan、Luca Fascione、Etienne Ferrier、Nigel Fisher、Jeppe Revall Frisvad、Robert G. Graf、Asbjørn Heid、Steve Hill、Wei-Feng Huang、John “Spike” Hughes、Keith Jeffery、Greg Johnson、Aaron Karp、Andrew Kensler、Alan King、Donald Knuth、Martin Kraus、Chris Kulla、Murat Kurt、Larry Lai、Morgan McGuire、Craig McNaughton、Don Mitchell、Swaminathan Narayanan、Anders Nilsson、Jens Olsson、Vincent Pegoraro、Srinath Ravichandiran、Andy Selle、Sébastien Speierer、Nils Thuerey、Eric Veach、Ingo Wald、Zejian Wang、Xiong Wei、Wei-Wei Xu、Tizian Zeltner 和 Matthias Zwicker。最后，我们要感谢 #emph[LuxRender] 的开发者和 #emph[LuxRender] 社区，特别是 Terrence Vergauwen、Jean-Philippe Grimaldi 和 Asbjørn Heid；看到他们在 #raw("pbrt") 的基础上构建的渲染系统令人欣喜，我们也从阅读他们的源代码和新渲染算法的实现中学到了很多。

特别感谢 Framestore 的 Martin Preston 和 Steph Bruning 帮助我们得以使用《地心引力》中的一个画面（图片由华纳兄弟和 Framestore 提供），也感谢 Weta Digital 帮助我们使用《阿丽塔：战斗天使》中的一个画面（© 2018 Twentieth Century Fox Film Corporation，保留所有权利）。

==== 出版

在第一版的出版过程中，我们还要感谢我们的编辑 Tim Cox，他愿意承担这个略显非传统的项目，并在整个过程中给予了指导和耐心。我们非常感谢 Elisabeth Beller（项目经理），她为本书付出了远超职责的努力；她将这个复杂项目掌控得井井有条、按期推进，能力令人赞叹，我们尤其感谢她对最终成果质量产生的切实影响。也感谢 Rick Camp（编辑助理）一路以来的诸多贡献。Windfall Software 的 Paul Anagnostopoulos 和 Jacqui Scarlott 负责了本书的排版；他们能够将作者自制的文学编程文件格式转化为高质量的最终成品，同时还兼顾了我们要求的多种特殊索引方式，对此我们深表感谢。也感谢 Ken DellaPenta（文字编辑）和 Jennifer McClain（校对），以及 Chen Design 的 Max Spector（正文与封面设计）和 Steve Rath（索引编制）。

对于第二版，我们要感谢 Greg Chalson，是他劝说我们扩充并更新本书；Greg 还确保了 Windfall Software 的 Paul Anagnostopoulos 再次负责本书的排版。我们再次感谢 Paul 为处理本书复杂的出版流程所付出的努力。最后，我们还要感谢 Elsevier 的 Todd Green、Paul Gottehrer 和 Heather Scherer。

对于第三版，我们要感谢负责该轮出版的 Todd Green，以及在整个过程中确保一切顺利进行的 Amy Invernizzi。我们很高兴 Paul Anagnostopoulos 和 Windfall Software 第三次参与这一过程；他的努力对本书的高制作水准至关重要，而这一点对我们来说非常重要。

第四版转由 MIT Press 出版；衷心感谢 Elizabeth Swayze 热情接纳本书、指导我们完成出版流程，并确保由 Paul Anagnostopoulos 再次负责排版。非常感谢 Paul 回来与我们合作完成又一个版本，也十分感谢 MaryEllen Oliver 在文字编辑和校对方面所做的出色工作。

==== 在线版

自 2023 年 11 月 1 日起，第四版全文可在网上免费阅读。非常感谢 MIT Press 和 Elizabeth Swayze 对本书免费在线版本的支持。

许多开源系统对 #emph[Physically Based Rendering] 在线版本的开发起到了重要作用。我们特别要感谢 Bootstrap、JERI、MathJax 和 JQuery 的开发者。我们还要感谢 Impallari Type 设计了用于正文的 Domine 字体，Christian Robertson 设计了用于代码的 Roboto Mono 字体，以及 Font Awesome 字体的设计者。

我们还要感谢所有通过 #emph[Patreon] 支持早期在线版本的人；截至 2023 年 11 月 1 日，他们包括：3Dscan、Abdelhakim Deneche、Alain Galvan、Andréa Machizaud、Aras Pranckevicius、Arman Uguray、Ben Bass、Claudia Doppioslash、Dong Feng、Enrico、Filip Strugar、Haralambi Todorov、Jaewon Jung、Jan Walter、Jendrik Illner、Jim Price、Joakim Dahl、Jonathan Stone、KrotanHill、Laura Reznikov、Malte Nawroth、Mauricio Vives、Mrinal Deo、Nathan Vegdahl、Pavel Panchekha、Pratool Gadtaula、Saad Ahmed、Scott Pilet、Shin Watanabe、Steve Watts Kennedy、Tom Hulton-Harrop、Torgrim Boe Skaarsmoen、William Newhall、Yining Karl Li 和 Yury Mikhaylov。不过，随着第四版发布，我们已经关闭了 #emph[Patreon] 赞助。

尽管本书已在网上发布，任何人均可免费阅读，但本书文字仍为 © Copyright 2004–2023 Matt Pharr、Wenzel Jakob 和 Greg Humphreys 所有，采用 CC BY-NC-ND 4.0 许可。书中插图采用 CC BY-NC-SA 4.0 许可，希望它们能对图形学课程的教学有所帮助。

==== 场景、模型与数据

许多个人和组织慷慨地为本书及 #raw("pbrt") 发行版提供了场景和模型。他们的慷慨帮助对我们 throughout 全书制作有趣的示例图像具有不可估量的价值。

我们非常感谢 Evolución Visual（www.evvisual.com）的 Guillermo M. Leal Llaguno，他建模并渲染了极具代表性的 #emph[San Miguel] 场景。该场景曾用于第二版封面，至今仍出现在书中的许多插图里。我们还要特别感谢 Marko Dabrovic（www.3lhd.com）以及 RNA Studios（www.rna.hr）的 Mihovil Odak，他们为本书早期版本提供了大量模型和场景，包括 Sponza 中庭、Sibenik 大教堂，以及本版图 16.1 中展示的 Audi TT 汽车模型。同时也要非常感谢 Florent Boyer，他提供了用于第 chap:bidir-methods 章部分图像的现代住宅场景。

衷心感谢 Laubwerk（www.laubwerk.com）的 Jan-Walter Schliep、Burak Kahraman 和 Timm Dapper，他们创作了 #emph[Countryside] 景观场景。该场景曾用于本书上一版的封面，并在本版的许多插图中使用。

非常感谢 Lucydreams（www.lucydreams.it）的 Angelo Ferretti 授权我们使用 #emph[Watercolor] 和 #emph[Kroken] 场景。它们为本版提供了精美的封面图像、为众多插图提供了素材，也带来了两个能够充分检验 #raw("pbrt") 能力的复杂场景。

Jim Price 慷慨提供了许多包含有趣体积介质的场景，显著提升了相关主题的插图质量。还要感谢 Beeple 以宽松许可提供 #emph[Zero Day] 和 #emph[Transparent Machines] 场景，以及 Martin Lubich 提供奥地利帝国皇冠模型。最后，衷心感谢 Walt Disney Animation Studios 提供具有制作级复杂度的 #emph[Moana Island] 场景以及精细的体积云模型。

兔子、佛像和龙模型由 Stanford Computer Graphics Laboratory 的扫描模型库提供。“killeroo”模型经 Phil Dench 和 Martin Rezard 许可收录（三维扫描和数字表示由 headus 完成，设计与黏土雕塑由 Rezard 完成）。第 9 章使用的龙模型扫描数据由 Christian Schüller 提供；同时感谢 Yasutoshi Mori 提供材质球和跑车模型。第 chap:bidir-methods 章中用于演示焦散的玻璃模型由 Simon Wendsche 提供。用于演示次表面散射的头部模型由 Infinite Realities, Inc. 根据 Creative Commons Attribution 3.0 许可提供。还要感谢“tyrant monkey”提供 BMW M6 汽车模型，以及“Wig42”提供早餐桌场景；二者均发布在 blendswap.com 上，同样采用 Creative Commons Attribution 3.0 许可。

我们在多个场景中使用了 #emph[PolyHaven] 网站（polyhaven.com）上的大量环境贴图进行 HDR 光照；这些贴图均采用 Creative Commons CC0 许可。感谢 Sergej Majboroda 和 Greg Zaal，我们使用了他们的环境贴图。

Marc Ellens 提供了多种光源的光谱数据，而多种显示器的光谱 RGB 测量数据则由 X-Rite 的 Tom Lianza 提供。同时感谢 Danny Pascale（www.babelcolor.com）允许我们收录他对色卡光谱反射率的测量结果。感谢 Mikhail Polyanskiy 通过 refractiveindex.info 提供折射率数据，也感谢 Anders Langlands、Luca Fascione 和 Weta Digital 提供收录于 #raw("pbrt") 的相机传感器响应数据。

=== 关于封面

封面上的 #emph[Watercolor] 场景由 Lucydreams（www.lucydreams.it）的 Angelo Ferretti 创作。其几何数据共需 2 GiB 的磁盘存储空间，纹理贴图则需 836 MiB。到了渲染时，该场景描述需要 15 GiB 内存，用于存储超过 3300 万个独立三角形、412 张纹理贴图以及相关数据结构。

== 延伸阅读

Donald Knuth 的文章 #emph[文学化编程]（Knuth 1984）阐述了文学化编程的主要思想，以及他的 #raw("web") 编程环境。开创性的 TEX 排版系统就是用 #raw("web") 编写的，并已作为一系列书籍出版（Knuth 1986；Knuth 1993a）。Knuth 和 Levy 以文学化程序的形式给出了 #raw("cweb") 文学化编程系统的实现（Knuth and Levy 1994）。Knuth 还以文学化形式出版了图算法集 #emph[The Stanford GraphBase]（Knuth 1993b），以及 #emph[MMIX] 指令集的模拟器（Knuth 1999）。这些程序读来令人愉悦，也出色地展示了各自的算法。网站 www.literateprogramming.com 提供了许多文学化编程相关文章的链接、可供下载的文学化程序，以及各种文学化编程系统；自 Knuth 最初提出这一思想以来，相关技术已经得到了许多改进。

我们所知其他以书籍形式出版的文学化程序还包括 #raw("lcc") 编译器的实现。该编译器由 Christopher Fraser 和 David Hanson 编写，并以 #emph[A Retargetable C Compiler: Design and Implementation] 为题出版（Fraser and Hanson 1995）。此外，还可参阅 Hanson 关于程序接口设计的著作（Hanson 1996）、Mehlhorn 和 Näher 对 LEDA 库实现的介绍（Mehlhorn and Näher 1999）、Valiente 的图算法集（Valiente 2002），以及 Ruckert 对 #emph[mp3] 音频格式的描述（Ruckert 2005）。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fraser, C., and D. Hanson. 1995. #emph[A Retargetable C Compiler: Design and Implementation]. Reading, Massachusetts: Addison-Wesley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hanson, D. R. 1996. #emph[C Interfaces and Implementations: Techniques for Creating Reusable Software]. Boston, Massachusetts: Addison-Wesley Longman.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Knuth, D. E. 1984. Literate programming. #emph[The Computer Journal] #emph[27], 97–111. Reprinted in D. E. Knuth, #emph[Literate Programming], Stanford Center for the Study of Language and Information, 1992.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Knuth, D. E. 1986. #emph[MetaFont: The Program]. Reading, Massachusetts: Addison-Wesley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Knuth, D. E. 1993a. #emph[TEX : The Program]. Reading, Massachusetts: Addison-Wesley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Knuth, D. E. 1993b. #emph[The Stanford GraphBase]. New York: ACM Press and Addison-Wesley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Knuth, D. E. 1999. #emph[MMIXware: A RISC Computer for the Third Millennium]. Berlin: Springer-Verlag.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Knuth, D. E., and S. Levy. 1994. #emph[The CWEB System of Structured Documentation: Version 3.0]. Reading, Massachusetts: Addison-Wesley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Mehlhorn, K., and S. Näher. 1999. #emph[LEDA: A Platform for Combinatorial and Geometric Computing]. Cambridge: Cambridge University Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Reinhard, E., G. Ward, P. Debevec, S. Pattanaik, W. Heidrich, and K. Myszkowski. 2010. #emph[High Dynamic Range Imaging: Acquisition, Display, and Image-Based Lighting]. San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ruckert, M. 2005. #emph[Understanding MP3]. Wiesbaden, Germany: GWV-Vieweg.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Valiente, G. 2002. #emph[Algorithms on Trees and Graphs], Berlin, Heidelberg: Springer-Verlag.]]

#v(0.25em)
