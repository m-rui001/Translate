#import "../template.typ": *
#ch-title[第 12 章　嵌入式设计过程：CAD/CAM 与原型制作]
#chapinfo([Eddi Pianca#super[1]], [(1)University of Canberra, Canberra, Australia \\ Eddi Pianca 邮箱：eddi.pianca\@canberra.edu.au])
#sec[12.1　学习目标]
本章将使学生掌握以下知识：

#nlist([理解设计过程以及 CAD 在该过程中的应用环节。], [总体了解不同 CAD 系统及其应用和文件结构。], [深入了解 CADD 作为设计工具的用途。], [了解各种数字原型制作与可视化工具。])

#sec[12.2　引言]
本节简要介绍设计过程、CAD/CAM 如何融入该过程，并概述各种 CAD/CAM 技术。若需更详细地理解本节所涉及的主题，可参阅所列参考文献。

#sec[12.3　设计过程与 CAD]
设计过程是设计师和工程师用来将项目划分为可管理步骤以寻找问题解决方案的一种方法。通常，设计过程由五个步骤组成：1. 任务书与任务明确，2. 概念生成，3. 细化与原型制作，4. 最终设计与文档编制，5. 制造（Bonollo，2016，第 17–18 页），参见图 1。

#fig("figures/472420_1_En_12_Fig1_HTML.png", "Diagram 1", [设计过程的双钻石图（Design Council，2021）], w: 82%)

需要指出的是，设计过程并非线性过程，因为设计过程中的任何步骤都可能需要返回到之前的步骤，以收集更多信息或重新考虑设计等。下面简要概述设计过程的各个步骤以及 CAD 的应用。#strong[设计任务简报与任务界定]包括理解客户设计任务书、界定问题和用户、收集信息（调研市场、人机工程学、人体测量学、标准等）、确定数量、估算成本、选择材料与工艺、为设计过程的后续步骤编制设计准则、构思可能的方案并制定项目时间表。确定合适的材料和制造工艺是一项重要考虑，因为它们会极大影响设计，以确保产品能以预期的零售成本制造。实施项目所需的技术，如合适的 CAD 软件包、3D 打印等，也需要确定，以确保项目可行。#strong[概念生成]是生成各种替代性构想，作为设计问题可能解决方案的阶段。在此阶段，通常会生成尽可能多的概念构想，一般不少于五个；这些构想通过一种跳出常规、自由流动的认知过程——即发散性思维——从不同方向和领域产生。通常，这些概念通过铅笔和纸手绘生成，或借助 Wacom 数位板等多点触控显示屏生成。然而，无论采用哪种技术，都需要一定水平的徒手草图绘制技能，才能充分表达设计意图。此阶段有时还会制作初步原型以评估构想。如今，在设计过程的这一早期阶段，CAD 越来越多地用于生成快速模型，以便及早测试和验证。这得益于 CAD 的进步，使 2D CAD 能够转换为 3D CAD，并具备多边形建模等其他功能，可快速生成复杂曲面，再将其转换为实体几何。多边形建模的一个例子是 CREO CAD 软件中的 Freestyle 工具，借助该工具，可对球体、立方体或平面等简单初始几何体轻松进行推拉，形成所需形状，再转换为实体。#strong[细化与原型制作]通过被称为聚合性思维的认知过程，将各种构想逐步缩小到一个最终设计。与上一步一样，这通常需要相同的徒手绘图技能，和/或使用 Wacom 数位板。通常还会制作手工制作的工坊原型，以验证人机工程学、比例、尺寸、功能和美学等设计要素。与概念生成步骤一样，此步骤也越来越多地使用 CAD 对设计进行建模、测试和 3D 打印，以验证其设计完整性。#strong[最终设计与文档编制。]在此阶段，将 CAD 模型完善到可投入制造的状态。这里可通过一系列 CAD 分析工具对 CAD 模型进行数值分析，例如静态和动态有限元分析（FEA）等，以确保设计的结构完整性，确认所有零件按预期装配配合，并进行 3D 打印以进一步验证。此步骤还包括编制满足制造要求的技术图纸和文档。一旦设计满足任务书的全部要求，便可进入下一步。

制造。该过程包括以下若干阶段。

#blist([阶段 1。物色合适的制造商，并了解他们对零件文件所要求的文件格式。], [第 2 阶段。将零件文件、技术图纸和制造要求发送给制造商，以检查零件是否适合制造、为每个零件的制造提供报价，并就改进制造提出任何建议变更。], [第 3 阶段。制造商的任何建议变更都需要进一步修改 CAD 模型、技术图纸和制造要求。], [第 4 阶段。一旦设计被认为可以投入制造，就制作一个工作原型，以测试并验证设计在其工作环境中的完整性。], [第 5 阶段。如果需要变更，则更新 CAD 模型，并按需重复制造阶段。], [第 6 阶段。设计被制造出来。])

#sec[12.4　设计流程与设计思维之比较]
设计流程是一种将问题划分为可管理的若干部分的方法，而设计思维（如第 3 章所述）则可在设计流程的任何节点加以运用，为出现的定义不明确的问题寻找解决方案（Dam & Siang, 2018）。换言之，设计流程是一系列步骤，而设计思维是一种能够催生创新解决方案的心智模式（Prud'homme van Reine, 2017, p.64, 70）。

#sec[12.5　CAD 系统]
如今，已有众多先进的计算机辅助设计（CAD）软件包可用于三维对象的建模。然而，所有这些软件包都基于两种系统：其一是参数化三维建模，其二是直接三维建模。

#strong[参数化三维建模]：在该系统中，模型中的每个实体都由若干特征构成，这些特征列于特征历史树中。特征可以是切割、拉伸、旋转、基准面、基准轴、基准点、草图、孔等。每个特征、实体及其所有关系、参数（长度、宽度、高度、半径、直径、力等）以及在装配体中的位置，均可通过特征历史树轻松追踪。参数化三维建模这一创新出现于 1987 年，当时 Parametric Technology Corporation（PTC）发布了 Pro/Engineer（ProE）CAD 软件。自首次发布以来，PTC 对 ProE 做了大量增强，并于 2011 年将其更名为 CREO。如今，参数化概念已被大多数 CAD 程序采用，如表 12.1 所示（Tornincasa & Di Monaco, 2010, p II-9 & II-17; Ault & Phillips, 2016）。

#block(breakable: false, width: 100%)[
#tabcap("12.1", [部分不同系统与级别之比较])
#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (auto, 1fr, 1fr, 1fr), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([#strong[CAD 软件]], [#strong[公司]], [#strong[系统]], [#strong[级别]]),
    [#strong[CREO]],
    [PTC],
    [参数化与直接（混合）],
    [中级别/高级别],
    [#strong[Catia]],
    [Dassault systemes],
    [参数化并带有“声明式建模”直接系统（混合）],
    [高级别],
    [#strong[Fusion 360]],
    [Autodesk],
    [直接式并带有参数化组件——基于云（混合）],
    [中级别],
    [#strong[Inventor]],
    [Autodesk],
    [直接式并带有参数化组件（混合）],
    [中级别],
    [#strong[KeyCreator]],
    [Kubotek3D],
    [直接三维建模],
    [中级别],
    [#strong[NX]],
    [Siemens],
    [参数化与直接建模（混合）],
    [高级],
    [#strong[Solid Edge]],
    [Siemens],
    [参数化与直接建模（混合）],
    [中级],
    [#strong[SolidWorks]],
    [Dassault Systèmes],
    [基于参数化特征并具备直接编辑能力（混合）],
    [中级],
    [#strong[SketchUp]],
    [Trimble Navigation],
    [直接建模器。曲面建模器。所有曲面均为平面。曲面以面片形式表示],
    [中级])
]

]

在表 12.1 中，级别指软件包的功能水平。高级软件包提供更多、更完善的功能，能够比中级软件包更轻松、更快捷地生成复杂几何体。不过，高级软件包的学习时间更长。参数化概念的一个优点在于模型完全关联，因此如果零件、装配体或工程图中的某个参数发生变化，相关零件、装配体和工程图就会自动更新以反映该变化。例如，一根轴装入孔中，两者之间具有设定间隙。如果改变轴的直径（参数 1），孔的直径就会自动更新，以保持设定的间隙（参数 2）。这确保了模型的完整性和设计意图得以保持。

然而，不利的一面是，参数化三维建模系统需要具备专业技能和知识的专门操作人员，而这些技能和知识需要大量时间和培训才能掌握（Tornincasa & Di Monaco，2010，第 II-5 至 II-7 页），（Alba，2018，March）。此外，还需要进行周密规划，确保模型、特征和文件结构合理，从而避免模型在演化过程中出现问题。如图 1 所示，CREO 窗口左侧显示有特征历史树，可用于管理和编辑模型。

#fig("figures/472420_1_En_12_Fig2_HTML.png", "Image 1", [动力关节的三维模型。来自 Parametric Technology Corporation（PTC）的 Creo（版本 7，2020）参数化三维建模系统], w: 82%)

#strong[直接建模]：在这种系统中，不存在参数化关联。因此，可通过移动、旋转、删除面、边等特征来快速、轻松地编辑模型特征，而无需考虑模型历史（Tornincasa & Di Monaco，2010，第 II-7 页）。这还使设计人员更容易处理由他人创建的模型。由于模型可以快速、轻松地生成，直接建模系统在设计过程的早期阶段可能非常有效。另一个优点是直接建模系统只需很短时间即可学会。其缺点是编辑操作可能导致零件不再可靠。例如，如果旋转轴的中心线被意外移动，可能导致该轴与其他零件发生干涉。或者，如果某项更改无意中改变了两个零件之间的公差，就可能导致运行时过度磨损。如今许多 CAD 系统采用混合方法，将参数化三维建模与直接建模融合在一起（Tornincasa & Di Monaco，2010，第 II-8 页）。这些系统在保持模型完整性的同时，获得了直接建模的灵活性和自由度。

#sec[12.6　CAD 文件类型]
在构建将要制造的 3D 参数化 CAD 模型时，通常会使用三种主要类型的文件：#strong[装配文件、零件文件和工程图文件]。装配文件的作用是将所有零件文件保存并组织在一起，而零件文件代表各个单独的零部件，这些零部件在实际中无法再进一步拆分。最后，工程图文件用于生成模型及其零件的 2D 技术制图（也称为工程图）。

#sec[12.7　CAD 参数化建模——装配文件与零件文件]
如前所述，CAD 通常用于设计过程中的“最终设计与文档编制阶段”，此时设计已经缩小为一个最终概念。之所以通常在这一阶段引入 CAD，是因为所有细节都已确定，而且最重要的是，预计不会发生重大的根本性变更。这里所说的细节是指：形状、尺寸、零件数量及其布局、材料、重量、制造工艺、功能、人机工程学、环境和社会方面的考虑、美学等。根本性变更是指会影响零件文件结构及其参数化关联的大范围细节变动。利用参数化建模，可以在装配体中构建包含多个零件的设计，并达到很高的精度。这使得可以对 CAD 模型进行数字化测试，包括检查零件之间的配合是否正确、通过有限元分析（FEA）检验结构完整性、验证零件的运动是否正确、评估可制造性、通过生成逼真的渲染图来评估美学效果，以及通过 3D 打印进行物理验证等。重要的是，在 CAD 建模过程中的任何时刻，都可以按需对模型进行调整。因此，CAD 大大缩短了产品设计并投放市场所需的时间。#strong[装配文件与零件文件的结构和引用关系]：在开始建立 3D CAD 参数化模型之前，需要仔细规划装配体中文件的结构。这一点很重要，可以确保模型在任何时候都易于编辑；为此必须仔细考虑特征的引用方式，以避免装配体中的文件之间形成循环引用。循环引用的问题在于，它会导致装配体无法重新生成，甚至变得不稳定。循环引用通常发生在编辑装配体中较早创建的零件（父级“A”），并将其引用到它的子级（装配体中较晚构建的零件“B”）时。这种循环引用的引用顺序表现为 A \< B \< A。大多数 CAD 系统会在创建任何循环引用时向你发出警告；不过，这通常只有在重新生成整个装配体时才会发生。因此，重要的是定期重新生成整个装配体，以便在循环引用深深嵌入引用方案之前发现它们。避免循环引用的最佳做法是只引用在当前文件之前创建的文件。在特征历史树中，这些文件位于你当前所处理文件的上方。在 3D 参数化模型中，特征历史树（或称模型树）的一个例子见图 1 中窗口的左侧。特征历史树也体现了文件结构；在图 1 中，它从最先创建的装配文件（DRIVE\_JOINT.ASM）开始，随后是所有零件文件。

在特征历史树中，每个零件文件也可以展开，以列出用于对该零件几何形状建模的所有特征。这可以在图 2 中看到，其中“DRIVE\_JOINT\_SKEL.PRT”文件的特征历史树（模型树）已展开，以显示其所有特征。

#fig("figures/472420_1_En_12_Fig3_HTML.png", "Image 2", [在窗口左侧的模型树中，DRIVE\_JOINT\_SKEL.PRT 零件文件已展开，以显示其所有特征。该模型由 Parametric Technology Corporation（PTC）的 Creo（7 版，2020）参数化三维建模系统创建。], w: 82%)

在三维 CAD 参数化建模中，构建每个零件时也需要进行平移视图操作（Bodein 等，2014，第 136 页）。在每个零件文件内，特征的选择、特征的组织方式以及参考的选择，对于维持软硬件性能并确保零件在需要时易于修改至关重要。构建不良的 CAD 模型在创建、编辑和重新生成时，可能比构建良好的模型耗费多得多的时间。因此，在开始建立 CAD 模型之前，操作人员需要了解一些用于组织和构建装配文件与零件文件的基本建模准则。#strong[面向装配文件的] #strong[通用 CAD 建模准则：]设计产品时，设计人员通常先以装配形式对产品进行草绘和绘图。这样，随着设计逐步演进，设计人员可以连同所有零件一起推进设计。自顶向下的设计开发方式同样适用于在 CAD 中对产品进行建模和设计。需要指出的是，尽管本章使用 CREO 来说明 CAD 的工作原理，但这些建模准则可应用于所有参数化三维 CAD 建模软件包。

以下是参数化 CAD 装配文件的建模准则：

#nlist([文件命名——在开始建立 CAD 模型之前，首先要为所有文件确定命名约定。这一点很重要，以便管理文件、避免文件名重复，并能轻松找到文件。], [装配文件——对于包含多个零件的产品，CAD 建模过程通常从装配开始。在 CAD 中，装配文件通常应只包含一些基准特征和零件文件。基准特征通常是一个基准坐标系和/或 x、y、z 基准平面，用作将所有零件文件放置到装配中的参考，如图 3 所示。图 3 在窗口左侧的模型树中，装配基准特征以蓝色高亮显示，并在模型窗口中以绿色显示。该模型由 Parametric Technology Corporation（PTC）的 Creo（7 版，2020）参数化三维建模系统创建。], [引用——采用简单的装配引用机制很重要。这可以通过将装配中的第一个零件文件用作参考文件来实现，该文件包含用于“驱动并定义模型”的所有参考。在 CREO 中，该参考文件称为骨架（Skeleton）文件；它可以自动创建，并如图 2 所示置于装配文件之后。参考文件应只包含基本参数化元素，供装配中所有其他零件文件作为参考使用。基本参数化元素包括草绘直线、草绘曲线、点、中心线、轴、曲面（相对于实体几何的面）以及由用户显式创建、用作“驱动并定义模型”的参考实体的平面。“驱动并定义模型”的含义是，通过编辑参考文件中的任一基本参数化元素，装配中其余零件文件及其特征将自动更新。], [驱动文件中唯一不应包含的特征是实体特征。], [实体特征应仅存在于装配中参考文件之后的零件文件内。], [不要从实体特征获取参考。], [重新装配（复用）同一零件。典型情况是装配体中有多个相同的紧固件。将同一零件重新装配到装配体的另一位置，比不断重建该零件要快得多、复杂度更低（装配体中的特征更少），也更容易。])

通用#strong[零件文件建模准则]：当产品仅由一个零件组成时，可应用以下准则：

#nlist([拆解零件，确定其基本功能几何元素（正方形、矩形、立方体、长方体、球体等）。确定用于建模每个元素的特征（CAD 工具）、它们彼此如何接口，以及它们的参考链接。], [构建参考——零件文件中的首批特征应包含基本参数化元素，供零件文件中的所有其他特征用作参考。基本参数化元素是由用户显式创建的草图线、草图曲线、点、中心线、轴线、曲面（不同于实体几何中的面）和平面，用作“驱动并定义零件”的参考实体。基本参数化元素的草图应尽可能简单。], [通过引用基本参数化元素来创建实体几何。尽量不要从任何实体几何中获取参考。], [如有需要，最好始终编辑基本参数化元素或插入更多基本参数化元素，而不是从实体几何中获取参考。], [对零件建模时，最后创建圆角、抽壳和拔模角。], [不要从圆角、抽壳和拔模角获取参考。])

示例装配体与零件文件结构：带有父子参考链接的 CAD 参数化装配体文件结构示例如图 2 所示。该文件结构以“装配体文件”开头，后接“参考零件文件-A”，后者是唯一参考“装配体文件”的文件。这意味着所有基本参数化元素都可以放在“参考零件文件-A”中，以“驱动并定义模型”（即整个装配体）。因此，装配体中的所有其他零件和子装配体都可以“参考零件文件-A”为参考。

#fig("figures/472420_1_En_12_Fig5_HTML.png", "Diagram 2", [带有父子参考链接的示例装配体文件结构], w: 82%)

在图 2 中，“组 1”中的所有零件文件均在装配体中创建，其用于构建实体几何的全部参考均取自“参考零件文件-A”中的基本参数化元素。“组 2”中的所有零件文件均在“子装配体文件”中创建，其用于构建实体几何的全部参考均取自“参考零件文件-B”中的基本参数化元素。该子装配体在“装配体文件”之外创建，然后导入“装配体文件”。随后，“子装配体文件”以“参考零件文件-A”为参考。这意味着子装配体的位置由“参考零件文件-A”定义。最后，“组 3”中的所有零件均在“装配体文件”之外单独创建，然后导入“装配体文件”。“组 3”中的每个文件都包含自身的基本参数化元素，用于为该文件内的实体几何提供参考。在“装配体文件”中，每个“组 3”文件的位置通过参考“参考零件文件-A”来定义。这种文件结构和参考方法的优点是，“装配体文件”（装配体模型）中的所有文件都可以通过“参考零件文件-A”进行管理。该方法大大减少了为修改模型而不得不更改装配体中每一个零件文件所带来的问题。

CAD 模型#strong[验证]：如今大多数 CAD 系统都具备易于使用的设计验证工具。借助这些工具，可以为每个零件指定材料，并赋予密度、抗拉强度、抗压强度、杨氏模量、泊松比、比热容、导热系数、硬度等材料属性。利用这些属性，可以分析和验证零件及整个模型的重量，包括其结构完整性、热完整性等。有限元分析（finite element analysis，FEA）的一个示例如图 4 所示。

#fig("figures/472420_1_En_12_Fig6_HTML.png", "Image 4", [由碳纤维和凯夫拉制成的单板滑雪板固定器高背的有限元分析（FEA）。该分析显示了施加于零件上的力所引起的挠度和应力，模拟了真实世界中会发生的情况。分析由 Parametric Technology Corporation（PTC）的 Creo（7 版，2020）参数化三维建模系统生成。], w: 82%)

验证工具还可以为模型表面应用颜色和表面处理（如纹理）。随后可以对模型进行照片级真实感渲染，以验证其外观品质，如图 5 所示。

#fig("figures/472420_1_En_12_Fig7_HTML.png", "Image 5", [六足机器人的渲染图。使用 Autodesk 的 Fusion 360 参数化三维建模系统建模。（衍生自 Bryce Cronin 的“Anansi Hexapod Robot”，CC BY 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], w: 82%)

还可以对模型进行剖切以检查零件如何装配在一起（见图 6），并生成爆炸视图以查看所有零件（见图 7）。

#fig("figures/472420_1_En_12_Fig8_HTML.png", "Image 6", [六足机器人的剖视图。使用 Autodesk 的 Fusion 360 参数化三维建模系统建模。（衍生自 Bryce Cronin 的“Anansi Hexapod Robot”，CC BY 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], w: 82%)

#fig("figures/472420_1_En_12_Fig9_HTML.png", "Image 7", [六足机器人的爆炸视图。使用 Autodesk 的 Fusion 360 参数化三维建模系统建模。（衍生自 Bryce Cronin 的“Anansi Hexapod Robot”，CC BY 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], w: 82%)

#sec[12.8　CAD 参数化建模——工程图文件]
CAD 工程图文件用于生成技术图样，以传达制造和装配说明。如今，制造零件对技术图样的需求已减少。这是因为 CAD 零件文件可以转换为多种格式，并直接发送给制造商（Xometry，2020）。不过，务必始终联系制造商，确认其需要何种文件格式或需要哪些技术图样。从 CAD 模型生成技术图样是一个相当容易的过程，但需要掌握以下基本知识：

技术图样#strong[标准]：技术图样需要遵循严格的标准，以确保说明明确无歧义。这些标准因国家而异，因此在准备发送给制造商的技术图样之前，务必先了解本国的标准。技术图样标准全面规定了物体、装配体、零件、特征（孔、轴、倒角、沉头孔、螺纹、紧固件、圆角、中心线、装配体等）、尺寸、文字、线宽等在图纸上的表达方式。如果标准应用不当，可能导致制造出有缺陷的零件。尽管大多数国家都有自己的技术图样标准，但多数以国际标准化组织（International Organisation for Standards，ISO）的标准 ISO 128–1:2020 为基础（ISO，2021）。表 12.2 列出了一些国家的技术图样标准。

#block(breakable: false, width: 100%)[
#tabcap("12.2", [部分国家的技术图样标准])
#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (auto, 1fr), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([#strong[国家]], [#strong[标准]]),
    [#strong[澳大利亚]],
    [AS1100],
    [#strong[加拿大]],
    [CAN3-B78.1-M83 技术图样],
    [#strong[美国]],
    [ASME Y14.5 和 Y14.5 M 以及 ISO 8015],
    [#strong[英国]],
    [BS 8888])
]

]

技术图样 #strong[图纸结构]：在为由多个零件构成的产品（装配体）生成技术图样时，成套图纸保持一定的结构十分重要。一种方法是将图纸分为以下三组：第一组包含装配图，用于展示产品装配后的形态。这是图纸集中的第一张（或第一批）图纸。通常，装配图上只标出产品的总体尺寸，使制造商能够了解产品的外观和大体尺寸、各零件如何配合以及如何装配产品，如图 8 所示。

#fig("figures/472420_1_En_12_Fig10_HTML.png", "Image 8", [铰链的装配图示例。该图使用 Parametric Technology Corporation（PTC）的 Creo（7 版，2020）参数化三维建模系统创建。], w: 82%)

第二组包含零件明细表图纸。每个零件的说明、材料、所需数量及其他信息均列于表中，如图 9 所示。

#fig("figures/472420_1_En_12_Fig11_HTML.png", "Image 9", [铰链的装配零件明细表图纸示例。该图使用 Parametric Technology Corporation（PTC）的 Creo（7 版，2020）参数化三维建模系统创建。], w: 82%)

第三组包含每个零件的图纸。每个零件的技术图样应包含制造该零件所需的全部信息，无需再参照装配图和零件明细表，如图 10 所示。这样，可将需要不同制造工艺（制作、铸造、锻造、机械加工等）的零件图纸分开，并发送给具备相应制造能力的制造商。例如，若某产品的装配体包含两个零件，其中零件一为砂型铸造，零件二由钣金制成，则在图纸集中，第 1 张图纸可为装配图，第 2 张为零件明细表，第 3 至第 5 张用于零件一，第 6 和第 7 张用于零件二。因此，为制造这两个零件，可将图纸 3 至 5 发给专门从事砂型铸造的制造商，而将图纸 6 和 7 发给钣金加工商。

#fig("figures/472420_1_En_12_Fig12_HTML.png", "Image 10", [Hinge\_Bent\_Arm 零件的技术零件图示例。该图使用 Parametric Technology Corporation（PTC）的 Creo（7 版，2020）参数化三维建模系统创建。], w: 82%)

技术图样 #strong[图纸幅面尺寸]：技术图样的图纸幅面采用 ISO-A 和 ISO-B 系列。务必查阅所在国家的标准，以确定优先采用哪一种。建议所有技术图样的图纸均设置图框，以标明图纸所载信息的范围。推荐的典型图纸幅面和图框尺寸如表 12.3 和表 12.4 所示。

#block(breakable: false, width: 100%)[
#tabcap("12.3", [ISO-A 技术图样图纸及图框尺寸。所有尺寸单位均为毫米])
#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (auto, 1fr, 1fr), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([#strong[图纸规格]], [#strong[图纸尺寸]], [#strong[图框尺寸——上/下和两侧]]),
    [#strong[A0]],
    [841 X 1189],
    [20 和 20],
    [#strong[A1]],
    [594 X 841],
    [20 和 20],
    [#strong[A2]],
    [420 X 594],
    [10 和 10],
    [#strong[A3]],
    [297 X 420],
    [10 和 10],
    [#strong[A4]],
    [210 X 297],
    [10 和 10])
]

]

#block(breakable: false, width: 100%)[
#tabcap("12.4", [ISO-B 技术图样图纸及图框尺寸。所有尺寸单位均为毫米])
#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (auto, 1fr, 1fr), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([#strong[图纸规格]], [#strong[图纸尺寸]], [#strong[边框尺寸——顶部/底部及两侧]]),
    [#strong[B1]],
    [707 X 1000],
    [20 和 20],
    [#strong[B2]],
    [500 X 707],
    [20 和 20],
    [#strong[B3]],
    [353 X 500],
    [10 和 10],
    [#strong[B4]],
    [250 X 253],
    [10 和 10])
]

]

每张图纸还必须有一个标题栏，它可以在一定程度上定制，以满足作者或组织的要求。标题栏示例见图 8、9 和 10。请务必查阅所在国家的标准，了解标题栏的要求和可选方案。#strong[技术制图] #strong[正交投影：] 在技术制图中，三维对象通常用称为正交投影的二维视图来表示。正交投影的目的是清楚地传达对象的形状和尺寸。这通过将对象表示为各种正交视图（如主视图、侧视图、俯视图、仰视图、剖视图等）并在视图上标注尺寸来实现，如图 8 和图 10 所示。正交视图通常表示为无阴影的线图，但也可以包含三维渲染的透视图，以帮助传达对象的形状，如图 8 和图 10 所示。

正交投影有两种类型——第一角投影和第三角投影，如图 11 所示。

#fig("figures/472420_1_En_12_Fig13_HTML.png", "Image 11", [第一角和第三角投影。（Williams，1993）], w: 58%)

在技术图纸上，必须用符号标明所采用的正交投影类型，如图 12 所示。此外，在一组图纸中，所有视图都必须采用第一角投影或第三角投影。同一组图纸中不得混用第一角投影和第三角投影。技术图纸中第三角投影的应用见图 8 和图 10。尽管第三角投影是最常用的方法，但务必查阅所在国家的标准，以确定优先采用哪一种。

#fig("figures/472420_1_En_12_Fig14_HTML.png", "Image 12", [第一角和第三角投影符号。这些符号的放置位置和尺寸示例见图 8 和图 10，其中包含‘第三角投影符号’], w: 82%)

技术#strong[绘图比例]：建议技术制图的正交视图最好按以下比例绘制。机械技术制图的推荐 ISO 比例见表 12.5。

#block(breakable: false, width: 100%)[
#tabcap("12.5", [推荐的技术制图比例（Standards Australia）])
#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (auto, 1fr, 1fr, 1fr), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([#strong[类别]], [table.cell(colspan: 3)[#strong[推荐比例]]]),
    [table.cell(rowspan: 2)[#strong[放大比例]]],
    [50:1],
    [20:1],
    [10:1],
    [5:1],
    [2:1],
    [],
    [#strong[原值比例]],
    [],
    [],
    [1:1],
    [table.cell(rowspan: 4)[#strong[缩小比例]]],
    [1:2],
    [1:5],
    [1:10],
    [1:20],
    [1:50],
    [1:100],
    [1:200],
    [1:500],
    [1:1000],
    [1:2000],
    [1:5000],
    [1:10,000])
]

]

#strong[阅读]#strong[技术图纸：] 对于由多个零件组成的产品（装配体），第一步是弄清装配后的产品是什么样子、尺寸多大、有多少个零件、每个零件由什么材料制成，以及所有零件如何装配在一起。这些信息可通过结合零件明细表阅读装配图页来了解。零件明细表还列出了图集中哪些图页包含每个零件的详细信息。第二步是阅读每个零件的图纸页，以了解其形状、尺寸以及制造该零件所需的全部必要信息。如图 10 所示，HINGE\_ARM\_BENT 零件有两个正投影视图，描述了其形状和尺寸。对于更复杂的形状，可能会有更多视图，包括剖视图和局部放大图，以完整描述该零件。此外，这些信息可能分布在不止一张图页上。图 10 还显示了该零件的着色透视图，有助于直观想象零件的外观。图纸上的其他信息包括材料，标注为“STAINLESS STEEL 304 SHEET”，因此合适的制造工艺是钣金切割与折弯。其余信息包含在标题栏中，其中注明了一般公差、尺寸单位（毫米）以及所采用的标准。要完全理解如何阅读技术图纸，重要的是参考你所在国家的相关标准。

#sec[12.9　CAD 文件传输]
所有 CAD 系统的问题在于，其文件无法在不同系统之间直接传输，因为它们使用不同的算法。因此，CAD 文件必须先转换为 STEP、VDA、STL 等格式，才能在另一个系统中打开（Jezernik，2003）。尽管转换后的文件及其全部细节可以在其他系统中查看，但其参数关联会丢失，导致文件编辑和模型修改的能力有限（Tornincasa & Di Monaco，2010，p II-12）。

#sec[12.10　用于 CAD 的 VR 与 AR]
虚拟现实（VR）是一种对现实世界进行数字模拟的环境，用户通过头戴式显示器完全沉浸于其中（Aloor 等，2016，3 月；Farshid 等，2018；Cabero-Almenara 等，2019），或置身于一个房间中，由投影仪将 VR 图像投射到墙壁、天花板和地板上。如今，VR 与 CAD 结合使用，主要用于近距离检查、交互，以及验证三维 CAD 模型的美观性、比例和人机工程学特性。VR 的优势在于，它能提供比平面屏幕更好的洞察（Keane，2019；Wong，2019）。增强现实（AR）使现实世界中的物体能够与数字生成的物体实时结合而得到增强（无缝叠加、混合、交织）（Cabero-Almenara 等，2019；Farshid 等，2018）。如今，AR 与 CAD 结合用于以下方面：获取最终用户对设计概念的反馈；增强技术图纸（在二维图纸上放置 AR 标记，这样通过智能手机查看图纸时，就会出现该产品的叠加三维图像）；通过将数字原型叠加到真实物体或用户身上来验证数字原型（例如，借助可穿戴原型，用户可以在屏幕上实时看到自己佩戴该原型的样子）；在制造装配过程中可视化零件的位置和方向；监控生产线上的质量控制；对工人姿势进行人机工程学监测；以及开展员工培训（Spasova 与 Ivanova，2020，第 498–499 页）。利用 AR 验证 CAD 模型的一个例子是堪培拉大学开展的一个项目。该项目用 CAD 设计了处方眼镜，并让公众利用 AR 测试其美学吸引力。任何人都可以在笔记本电脑的触摸屏显示器上选择一副数字处方眼镜原型。然后，站在笔记本电脑显示器前，他们便可以在显示器中实时看到自己戴着眼镜的样子，就像照镜子一样。

#sec[12.11　CAM 与 CNC]
计算机辅助制造（computer-aided manufacturing，CAM）利用计算机系统实现制造过程自动化，从而以很高的准确度和精度制造产品。这些制造过程由计算机数控（computer numeric control，CNC）机床完成（Latif 等，2021，第 2549–2550 页）。这些机床执行的制造工艺包括铣削、车削、切割（激光、水刀和等离子）、CNC 雕铣、电火花加工（electrical discharge machining，EDM）、焊接、3D 打印等。CAM 流程通常从 CAD 开始，在 CAD 中生成待制造零件的几何模型（Elser 等，2018，第 1514 页）。如前所述，随后将 CAD 几何文件转换为合适的格式，使 CNC 机床能够将其转换为机器语言。机器语言包含 CNC 机床制造该零件所需的全部指令。两种常见的机器语言是 G 代码和 STEP-NC（Latif 等，2021，第 2563–2564 页）。CAM 的优点是能够加快制造过程并降低成本。然而，设备可能价格高昂，而且通常需要熟练人员。#strong[3D] #strong[打印]：3D 打印是一种能够将三维数字模型制成实体物件的工艺。它也称为增材制造，是一种将材料逐层叠加来制成物件的工艺（Shahrubudin 等，2019）。通常，三维数字模型在 CAD 中创建，并且在大多数情况下会进行 3D 打印，以验证设计的美观性、配合性、人体工学、功能性等。如今，3D 打印已用于各个行业，不仅用于制造原型，而且随着技术发展，越来越多地用于批量制造最终使用的零件和产品（Ngo 等，2018，第 172–173 页）。在设计过程中，3D 打印原型的优势已大大缩短了新产品上市所需的时间和成本。

3D 打印在设计和制造方面的优势如下：

#nlist([在设计过程中，3D 打印原型已大大缩短了新产品上市所需的时间和成本。它使设计人员能够在 CAD 建模过程的任何阶段快速验证其设计构想。], [在制造方面：3D 打印能够生产定制化产品；由于产品可以在更靠近最终用户的地方制造，运输成本得以降低；使企业具有更大的灵活性和更强的质量控制能力，因为它们能够更好地管理整个流程；能够打印多种材料，并且新的 3D 打印材料不断推出（Shahrubudin 等，2019，第 1286–1287 页）；无需昂贵的工装模具，例如传统铸造工艺所需的模具；与压铸和注塑成型等传统制造工艺相比，3D 打印可以生产任何形状，无论其复杂程度如何（Ngo 等，2018，第 173 页）。])

然而，在批量生产中使用 3D 打印零件时，与常规制造工艺相比仍存在一些缺点。例如，3D 打印零件需要相当长的打印时间，小零件需要几分钟，大零件则需要数小时。相比之下，对于压铸和注塑成型等常规工艺，小零件只需几秒钟，大零件也只需 1–2 分钟（Kridli 等，2021，第 100–112 页）。3D 打印零件的另一个问题是其力学性能不如采用压铸和注塑成型等常规方法制造的零件。因此，3D 打印最适合制造承受较低结构载荷的零件（Chen 等，2020，第 7 页）。

3D 打印方法：3D 打印方法有多种，以下是目前常用的七种主要方法：

#nlist([熔融沉积成形（Fused deposition modelling, FDM）是一种工艺：将热塑性聚合物丝材送入可移动的 (x, y, z) 加热喷嘴，由喷嘴熔化塑料并逐层沉积，从而构建三维物体。该工艺的优点是成本低、操作简单，且与其他 3D 打印工艺相比速度尚可。然而，成形件的力学性能差、表面质量差（Ngo 等，2018，第 174 页）。], [选择性激光烧结（Selective laser sintering, SLS）是在成形床上依次铺展非常薄且紧密堆积的粉末层。每铺一层后，激光束将其熔合到前一层。如此重复直至三维零件成形。随后用真空吸除多余粉末。SLS 可用于制造由多种塑料聚合物、金属和合金构成的零件。SLS 的优点是零件分辨率高、表面质量好。如果粉末未用粘结剂熔合，零件还可具有良好的力学性能。其缺点是工艺速度慢且成本高。], [选择性激光熔化（Selective laser melting, SLM）与 SLS 相同，只是仅适用于各种金属和金属合金。SLS 仅部分熔化粉末，而 SLM 则将粉末完全熔化并熔合在一起。因此，SLM 可制造具有优异力学性能的零件。], [光固化成形（Stereolithography, SLA）使用紫外激光束选择性地固化光敏热固性聚合物树脂，一次一层，从而构建三维物体。SLA 是第一种 3D 打印技术。其优点是能制造质量高、分辨率精细、表面光滑的零件。其缺点是相对昂贵且速度慢（Ngo 等，2018，第 174 页；Ge 等，2020，第 2–4 页）。], [数字光处理（Digital Light Processing, DLP）基本与 SLA 相同，只是将紫外光以图案形式投射到光敏热固性聚合物树脂表面，使其一次一层地固化，从而构建三维物体。DLP 的优点是能快速制造高分辨率零件。因此，它适合制造大型零件（Ge 等，2020，第 2–4 页）。], [喷墨打印（Inkjet Printing）通过移动的喷墨头选择性地沉积微米级材料液滴，一次一层，直至三维物体完成。液滴沉积后立即由紫外光固化。该工艺成本低，零件精度和分辨率高。该工艺可打印多种材料，如聚合物、陶瓷、生物材料（模拟活组织和细胞胚胎组分的材料）（Ge 等，2020，第 2–4 页；Ogunsanya 等，2021，第 427–428 页；Jammalamadaka 与 Tappa，2018，第 2 页）。喷墨打印的缺点之一是层间粘附力不足（Ngo 等，2018，第 176 页）。], [定向能量沉积（direct energy deposition，DED）或直接金属沉积（direct metal deposition，DMD）利用移动喷嘴同时沉积材料（以丝材或粉末形式）并输送能量束（激光、电弧或电子束），使金属逐层熔化，直至构建出物体。若使用激光或电弧，该工艺在惰性气氛中进行；若使用电子束，则需要真空环境。该工艺不仅适于 3D 打印金属（尤其是高性能高温合金），也适于打印塑料和陶瓷（Ngo 等，2018，第 174–175 页；Liu 等，2019，第 1、2 页；Dávila 等，2020，第 3379–3380 页）。三种 DED 方法（激光、电弧或电子束）的优缺点如下：基于激光的方法——当采用粉末作为沉积金属时，所制造零件的质量高于使用丝材制造的零件。不过，采用丝材更适合实现较高的沉积速率。零件的几何形状会影响其热行为，进而影响零件质量。这可能需要后处理，从而增加时间和成本（Dávila 等，2020，第 3379 页）。])

基于电弧的方法——优点是设备成本低于激光和电子束方法；沉积速率高，适合打印中型至大型部件；表面质量和尺寸控制优于激光和电子束方法。缺点可能是层间孔隙；不过，新技术正在解决这一问题（Dávila 等，2020，第 3379–3380 页）。电子束方法——优点是沉积速率高于激光或电弧方法，因此适合打印大型部件。缺点是成本较高，原因在于需要高真空以及 X 射线防护（Dávila 等，2020，第 3380 页）。

#sec[12.12　车间]
对于设计与工程而言，车间集中了通过传统方式和/或数字化方式制作物理原型所需的全部设备与空间。传统方法通常用于在正式进入 CAD 设计之前验证设计概念，而数字化方法一般用于根据 CAD 模型制作物理原型。不过，CAD 模型的物理原型既可借助传统方法制作，也可借助数字化方法制作。澳大利亚堪培拉大学的车间同时配备了传统制造设备和数字化制造设备（见图 13 和 14）。堪培拉大学的教职工和学生利用车间设施开展研究、教学与学习。

#fig("figures/472420_1_En_12_Fig15_HTML.jpg", "Image 13", [传统切削、铣削与车削], w: 82%)

#fig("figures/472420_1_En_12_Fig16_HTML.jpg", "Image 14", [数控三轴雕刻机], w: 82%)

#sec[12.13　案例研究——六足机器人项目]
引言：本案例研究将探讨澳大利亚堪培拉大学（University of Canberra，UC）的两名荣誉学位学生（Christopher Lane 和 Bryce Cronin）如何应用设计流程和 CAD 来设计和制造一台六足机器人。该项目的目标是设计并制造一台可作为堪培拉大学机器人学课程实用教学资源的机器人。该项目的最终成果是设计并制造出一台六足机器人，如图 15 所示。传统六足机器人设计通常每条肢体具有两到三个自由度（Degrees of Freedom，DoF），与此不同，UC 六足机器人每条肢体具有四个自由度。

#fig("figures/472420_1_En_12_Fig17_HTML.png", "Image 15", [UC 六足机器人三维 CAD 模型。使用 Fusion 360 CAD 软件构建。（Bryce Cronin/CC BY-NC-ND 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], w: 82%)

#strong[六足机器人的设计流程]

通常，所有设计项目都始于一个问题。在本例中，问题是 UC 缺少可用于其机器人学课程的实用教学资源。因此，决定设计并制造一台六足机器人（Hexapod Robot），以满足初阶与高阶机器人学课程的需要。同时还决定在 UC 内部自行设计并制造这台六足机器人。原因在于 UC 的研究人员具备：

#nlist([具备设计和制造机器人的专长与经验。], [拥有合适的 CAD 软件（Fusion 360）以及使用该软件的专长。], [拥有设备齐全的机器人实验室与车间，具备制作原型（3D 打印）、制造和测试机器人所需的一切设施。])

新六足机器人项目的设计与制造包含以下五个设计流程步骤：

项目简报与任务澄清（设计流程第 1 步）

#blist([理解项目简报。这包括围绕设计准则进行讨论、制定并达成一致；这些准则要求机器人：可在 UC 开设的初阶与高阶机器人学课程中用作实用教学资源；可升级以满足未来发展与研究需要；所有代码和实体组件均可由学生轻松修改，以帮助其理解机器人学概念；代码可实现行走、挥手等简单动作，作为学生开发自己代码的起点；在可能的情况下，所有组件与代码均由 UC 内部设计并制造；可安全运行。], [编制了时间表、预算和可交付成果。], [编制了一份研究报告。报告开篇简要申明了项目目标与设计准则，随后调研了其他机器人设计方案，并评估其优缺点是否满足项目简报的要求。报告涵盖合适的材料、制造工艺、现成组件、理想特性与功能、软件架构、维护、安全考量，以及针对新设备的风险缓解策略。])

风险缓解工作识别了与项目相关的可能风险及其缓解方式。风险包括 Covid-19 带来的问题、软件安全、硬件安全以及所有人员受伤。风险缓解策略采用表 12.6 所示的风险分析矩阵，对项目全过程中识别出的风险进行分类。

#block(breakable: false, width: 100%)[
#tabcap("12.6", [风险分析矩阵])
#block(breakable: false, width: 100%, above: 0.4em, below: 0.9em)[#align(center)[#image("../figures/472420_1_En_12_Tab6_HTML.png", width: 84%)]]
]

报告最后列出了一系列设计指南，用以指导设计流程的后续阶段，其中包括时间表、预算和可交付成果。#strong[概念生成（设计流程第 2 步）]

根据研究报告和进一步的头脑风暴，机器人的运动灵活性被确定为首要设计目标。这将使机器人能够执行一系列任务，例如穿越不平坦地形，以及为人类—机器人交互（HRI）执行基于手势的通信。研究还决定，采用模块化设计最能满足全部设计标准。为实现这一点，生成了数页概念设计，表现为粗略的手绘草图，见图 16。随后，从每个概念中选出最能满足设计标准的特征组合起来，构成一个初始六足机器人概念。使用 Fusion 360（Parametric）生成了该初始概念的快速 CAD 模型，见图 18、19。该模型还包含现成的电子元件（见图 17）和所有紧固件。电子元件和紧固件按其精确尺寸建模为基本形状，以确保它们在模型中正确装配。除现成零件外，所有零件均设计为可在内部进行 3D 打印。CAD 模型使所有零件及装配体的配合、功能和可制造性能够得到仔细研究。

#fig("figures/472420_1_En_12_Fig18_HTML.png", "Image 16", [以粗略手绘草图呈现的概念设计], w: 82%)

#fig("figures/472420_1_En_12_Fig19_HTML.png", "Image 17", [现成电子元件], w: 82%)

#fig("figures/472420_1_En_12_Fig20_HTML.png", "Image 18", [UC 六足机器人初始概念设计。（Bryce Cronin/CC BY-NC-ND 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], w: 82%)

#fig("figures/472420_1_En_12_Fig21_HTML.png", "Image 19", [UC 六足机器人初始概念机械臂设计。（Bryce Cronin/CC BY-NC-ND 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], w: 82%)

#strong[改进 CAD 模型与原型制作（设计流程步骤 3）] 从初始概念 CAD 模型中识别出若干设计改进，以简化并减少零件数量、改善关节功能、扩展设计的模块化程度（使其可重新配置），并使机器人更易于装配。

使用 Fusion 360（Parametric）3D CAD 软件生成了新的、细节完整的六足机器人三维 CAD 模型。新模型纳入了从初始 CAD 模型中识别出的所有设计改进。新的 CAD 模型表明，新的六足设计满足以下全部设计标准：

#blist([该设计高度模块化且直观，使机器人适用于入门和高级机器人课程、未来开发升级以及研究。], [模块化设计允许重新排列零件，从而可以延长或缩短腿，也可以完全重新定位每条腿中的关节。], [径向对称设计允许增加或移除腿。], [六条腿提供了充足的运动灵活性，尤其是在穿越不平地形时，或即使部分腿失效仍能继续运行。这是因为六足机器人可以在不平地形上调整其姿态和重心，从而提供更好的静态稳定性。], [六足机器人的软件架构建立在常用的开源软件 ROS（机器人操作系统）之上。ROS 是一种简单而灵活的中间件，可对机器人的电机和传感器进行高速同步控制。使用 ROS 构建系统架构的优势在于，它可以集成大量库和工具，使未来升级更容易且集成得更好。], [它可以根据速度和稳定性要求以多种方式（步态）行走。初始设计采用三足步态，在运动过程中任意时刻交替将三条腿置于地面、对侧三条腿抬离地面，如图 20 所示。不过，该设计允许日后对 ROS 进行升级，使机器人能够采用动态步态。这意味着它可以根据地形改变落足方式和姿态，从而获得更好的平衡和更自然的运动。图 20 行走运动。（Bryce Cronin/CC BY-NC-ND 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], [与每条腿通常具有两或三个自由度（DoF）的传统六足设计不同，该设计每条腿具有四个自由度。这使 UC 六足机器人能够执行各种预编程动作，如图 20 和图 22 所示。], [它可以安装各种附加装置，如夹爪、360° 相机等，如图 21 所示。图 21 可选附加装置。（Bryce Cronin/CC BY-NC-ND 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], [它可以自行翻转过来并继续执行动作，例如倒置行走。], [它可以向人类协作者做手势和摆出姿态，以此作为向现场非技术人员表达意图和进行沟通的一种方式，例如挥手、轻拍、招手等。], [所有主要部件都设计得易于进行 3D CAD 建模、修改和 3D 打印。对这些零件采用 3D 打印的原因是，在零件数量相对较少的情况下，它比 CNC 加工或传统注塑成型更具成本效益。它还避免了使用昂贵的现成机器人部件。此外，由于可以在内部进行 3D 打印，周转时间能够大幅缩短，使其更适合教学和研究应用。图 22 展开运动。（Bryce Cronin/CC BY-NC-ND 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], [唯一的现成部件是电子元件、所有紧固件、轴承和橡胶脚垫。现成电子元件如图 24 所示。内部现成电子元件的配置方式使日后可以轻松添加额外的电子设备，并与现有电子元件通信。该六足机器人设计最多可承载 2 kg 的额外电子设备和器材。])

六足机器人的新 3D CAD 模型使 CAD 模型得以进一步细化，并验证了所有零件的装配配合（公差）。

重新设计的原型制作：从细化的 CAD 模型出发，制作了一台功能完整的六足机器人原型，如图 23 所示。这项工作包括使用内部 FDM 打印机对两名 UC 荣誉学生设计的所有部件进行 3D 打印。所用材料为聚乳酸（PLA），这是一种由可再生资源制成、以丝材形式供应的热塑性塑料。选择 FDM 工艺和 PLA 材料是因为它们成本低、制得的零件具有满足设计要求的足够强度，而且工艺简单。所有电子元件（见图 24）和紧固件均为现成采购。对原型进行了全面测试，以验证零件的装配、配合、关节运动、电子系统和 ROS。

#fig("figures/472420_1_En_12_Fig25_HTML.png", "Image 23", [六足机器人工作原型], w: 82%)

#fig("figures/472420_1_En_12_Fig26_HTML.png", "Image 24", [现成电子元件及示意图], w: 82%)

#strong[测试重新定义的设计]：测试表明，六足机器人满足设计准则的全部要求。测试只发现了一个设计问题，即关节周围的螺栓会自行松脱。#strong[最终设计原型制作与文档编制（设计流程第 4 步）]

为解决关节周围螺栓自行松脱的问题，重新设计了六足机器人 CAD 模型的腿部构件，在关节处加入轴承。腿部构件设计上的差异见图 25 和图 26，其中后者为重新设计的版本。轴承见图 27 所示的腿部组件 CAD 爆炸模型。

#fig("figures/472420_1_En_12_Fig27_HTML.png", "Image 25", [用红圈标出螺栓自行松脱问题所在的腿部设计], w: 44%)

#fig("figures/472420_1_En_12_Fig28_HTML.png", "Image 26", [螺栓自行松脱问题已解决的最终腿部设计，将相关位置用红圈标出。（Bryce Cronin/CC BY-NC-ND 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], w: 82%)

#fig("figures/472420_1_En_12_Fig29_HTML.png", "Image 27", [UC 六足机器人腿部三维 CAD 模型爆炸视图。使用 Fusion 360 CAD 构建。（衍生自 Bryce Cronin 的“Anansi Hexapod Robot”，CC BY 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], w: 82%)

六足机器人的最终三维 CAD 模型见图 28、图 29 和图 30。六足机器人模型的 CAD 爆炸视图（见图 27 和图 29）展示了零件与装配体的模块化设计。

#fig("figures/472420_1_En_12_Fig30_HTML.png", "Image 28", [UC 六足机器人三维 CAD 模型。使用 Fusion 360 CAD 软件构建。（衍生自 Bryce Cronin 的“Anansi Hexapod Robot”，CC BY 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], w: 82%)

#fig("figures/472420_1_En_12_Fig31_HTML.png", "Image 29", [UC 六足机器人三维 CAD 模型爆炸视图。使用 Fusion 360 CAD 软件构建。（衍生自 Bryce Cronin 的“Anansi Hexapod Robot”，CC BY 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], w: 82%)

#fig("figures/472420_1_En_12_Fig32_HTML.png", "Image 30", [UC 六足机器人三维 CAD 模型渲染图。使用 Fusion 360 CAD 软件构建。（Bryce Cronin/CC BY-NC-ND 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], w: 82%)

一条腿部组件和中央机身的最终三维 CAD 模型零件见图 31，零件说明见表 12.7。由于六足机器人采用模块化设计，仅有 11 种不同的三维打印零件。如图 31 所示，其中包括中央机身的三种不同打印零件，以及所有腿部组件的八种不同打印零件。

#fig("figures/472420_1_En_12_Fig33_HTML.png", "Image 31", [UC 六足机器人最终设计，展示一条腿和中央机身的三维打印零件。所有零件的说明见表 12.6。（衍生自 Bryce Cronin 的“Anansi Hexapod Robot”，CC BY 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], w: 82%)

#block(breakable: false, width: 100%)[
#tabcap("12.7", [图 35 的零件清单])
#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (auto, 1fr), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([#strong[序号]], [#strong[说明]]),
    [#strong[1]],
    [中央机身半透明罩——使用 Accura（丙烯酸酯基塑料）经 SLA 打印],
    [#strong[2]],
    [中央机身锚定件——使用尼龙 12 经 SLS 打印],
    [#strong[3]],
    [中央机身锚定件盖——使用尼龙 12 经 SLS 打印],
    [#strong[4]],
    [中央机身连接件——使用尼龙 12 经 SLS 打印],
    [#strong[5]],
    [腿部枢轴连接件——使用尼龙 12 经 SLS 打印],
    [#strong[6]],
    [腿部枢轴连接件盖——使用尼龙 12 经 SLS 打印],
    [#strong[7]],
    [腿部中间连接件——使用尼龙 12 经 SLS 打印],
    [#strong[8]],
    [腿部上脚垫——使用尼龙 12 经 SLS 打印],
    [#strong[9]],
    [腿部下脚垫——使用尼龙 12 经 SLS 打印],
    [#strong[10]],
    [腿部轴承座——使用尼龙 12 经 SLS 打印],
    [#strong[11]],
    [腿部轴承间隔垫圈（未示出）——使用尼龙 12 经 SLS 打印])
]

]

#strong[最终设计的原型制作与测试]：构成机器人中央机身和一条腿部组件的新零件分别保存为 STL 格式并进行 3D 打印。每个零件的打印工艺和材料如表 12.7 所示；重要的是，这些工艺和材料与最终制造的六足机器人所用的一致，以检验其有效性。将打印出的零件连同其现成电子元件、轴承和紧固件一起装配并测试。测试结果表明，关节处的螺钉松脱问题已经解决，最终设计满足所有设计准则。#strong[文档：] 文档包括：1. 完整六足机器人装配体的 Fusion 360（参数化）三维 CAD 模型；2. 用户手册；3. 最终报告，概述开发过程并提出六足机器人未来开发建议。

用户手册内容如下：

#nlist([封面页，含六足机器人图像], [所有零件的图像及完整零件清单。零件清单包括每个零件的说明、材料、制造工艺、供应商和数量。], [装配说明。], [操作说明。], [六足机器人执行各项功能的图像。], [软件。], [编程（编码）说明。], [技术规格。], [3D 打印零件的制造说明。], [维护说明。])

未来开发建议包括：

#nlist([开发电池等便携式机器人供电方式。目前，六足机器人采用有线电源供电。重要的是，六足机器人所使用的所有电子元件均支持电池供电，且无需进一步修改。], [进一步开发电子硬件，以扩展机器人的功能。], [进一步开发软件，以改进行走步态和手势动作。])

#strong[制造（设计流程第 5 步）] 为制造六足机器人，两名 UC 荣誉学位学生在 Fusion 360（参数化）CAD 软件中建模的所有零件均分别保存为 STL 格式。除两个零件外，其余零件均使用 Nylon 12 在 SLS 3D 打印机上打印（如表 12.7 所示）。选择这种打印工艺和材料的原因是，所制造的零件具有良好的力学性能，适合实际工作应用，同时具有高尺寸精度和高质量表面光洁度。其余两个零件使用半透明、带纹理的丙烯酸酯基塑料在 SLA 打印机上打印（如表 12.7 所示）。选择这种工艺和材料是因为其外观近乎透明且力学性能很好，使零件适合功能性用途。所有电子元件（如图 24 所示）和紧固件均为市售现成件。

装配、测试与交付：组装了一台功能完备的六足机器人，如图 32 和 33 所示。六足机器人经过了全面测试，并满足所有设计准则。

#fig("figures/472420_1_En_12_Fig34_HTML.png", "Image 32", [正在装配的 UC 六足机器人最终设计。所有零件的说明参见表 12.6。（Bryce Cronin/CC BY-NC-ND 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], w: 82%)

#fig("figures/472420_1_En_12_Fig35_HTML.png", "Image 33", [最终可正常工作的 UC 六足机器人。（Bryce Cronin/CC BY-NC-ND 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]）], w: 82%)

一台功能完备的六足机器人（见图 36）已按时、按预算交付，并附有完整文档（1. 完整的 Fusion 360（参数化）CAD 模型；2. 用户手册；3. 最终报告，概述开发过程，并提出六足机器人的未来开发建议）。

#sec[12.14　复习题]
#blist([问题 1：在设计过程的哪个阶段应确定材料和工艺，为什么？], [问题 2：在设计过程的哪个阶段可以使用 CAD？], [问题 3：在将文件发送给制造商之前需要做什么？], [问题 4：工作原型应在哪里测试？], [问题 5：有多少种不同的 3D CAD 建模系统，它们分别叫什么，各有哪些相对优势和劣势？], [问题 6：不同类型的 3D 参数化 CAD 模型文件有哪些？], [问题 7：什么是循环引用，如何避免循环引用？], [问题 8：应将哪些元素用作参考，它们分别是什么？], [问题 9：哪些特征不应被用作参考？], [问题 10：在零件文件中，哪些特征应最后创建？], [问题 11：CAD 工程图文件有什么用途？], [问题 12：为什么技术制图标准很重要？], [问题 13：技术制图图纸通常划分为多少组，它们分别是什么？], [问题 14：什么是正投影，其作用是什么？], [问题 15：VR 和 AR 在 CAD 中通常用于什么？], [问题 16：3D 打印有哪些优点和缺点？], [问题 17：以下两种 3D 打印方法有什么区别：SLA 和 SLS？], [问题 18：为什么在模型中包含所有零件（包括外购件）很重要？])

#oanote[#strong[开放获取] 本章依据知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议（#link("http://creativecommons.org/licenses/by-nc-nd/4.0/")[http:\/\/creativecommons.org/licenses/by-nc-nd/4.0/]）的条款授权，允许以任何媒介或格式进行任何非商业性使用、共享、分发和复制，前提是您适当署名原作者和来源、提供知识共享许可协议的链接，并说明是否修改了许可材料。根据本许可协议，您无权共享基于本章或其部分内容改编的材料。本章中的图像或其他第三方材料均包含在本章的知识共享许可协议范围内，除非在材料署名行中另有说明。如果某材料未包含在本章的知识共享许可协议范围内，且您的预期用途未被法定规定允许或超出许可的使用范围，则您需要直接向版权持有人获取许可。]
#sec[参考文献]
#reflist([Alba, M. (Retrieved 2018, March). #link("https://www.engineering.com/story/whats-the-difference-between-parametric-and-direct-modeling")[https:\/\/www.engineering.com/story/whats-the-difference-between-parametric-and-direct-modeling].], [Aloor, J. J., Sahana, P. S., Seethal, S., Thomas, S., & Pillai, M. R. (2016, March). Design of VR headset using augmented reality. In #emph[2016 international conference on electrical, electronics, and optimization techniques (ICEEOT)] (pp. 3540–3544). IEEE.], [Ault, H. K., & Phillips, A. (2016). Direct modeling: Easy changes in CAD?], [Bodein, Y., Rose, B., & Caillaud, E. (2014). Explicit reference modeling methodology in parametric CAD system. #emph[Computers in Industry,] #emph[65]#h(0em)\(1), 136–147.https:\/\/doi.org/10.1016/j.compind.2013.08.004], [Bonollo, E. (2016). #emph[Product design: a course in first principles]. Upfront Publishing, Calwell, A.C.T.], [Cabero-Almenara, J., Barroso-Osuna, J., Llorente-Cejudo, C., & Fernández Martínez, M. D. M. (2019). Educational uses of augmented reality (AR): Experiences in educational science. #emph[Sustainability,] #emph[11]#h(0em)\(18), 4990.https:\/\/doi.org/10.3390/su11184990], [Chen, M. Y., Skewes, J., Daley, R., Woodruff, M. A., & Rukin, N. J. (2020). Three-dimensional printing versus conventional machining in the creation of a meatal urethral dilator: Development and mechanical testing. #emph[BioMedical Engineering OnLine,] #emph[19]#h(0em)\(1), 1–11.https:\/\/doi.org/10.1186/s12938-019-0745-z], [Cronin, B. (2020). #link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod].], [Dam, R., & Siang, T. (2018). What is design thinking and why is it so popular. #emph[Interaction Design Foundation].], [Dávila, J. L., Neto, P. I., Noritomi, P. Y., Coelho, R. T., & da Silva, J. V. L. (2020). Hybrid manufacturing: a review of the synergy between directed energy deposition and subtractive processes. #emph[The International Journal of Advanced Manufacturing Technology], 1–14.], [Design Council. (2021). #link("https://www.designcouncil.org.uk/news-opinion/what-framework-innovation-design-councils-evolved-double-diamond")[https:\/\/www.designcouncil.org.uk/news-opinion/what-framework-innovation-design-councils-evolved-double-diamond]. Accessed 11 Dec 2021], [Elser, A., Königs, M., Verl, A., & Servos, M. (2018). On achieving accuracy and efficiency in additive manufacturing: Requirements on a hybrid CAM system. #emph[Procedia CIRP,] #emph[72], 1512–1517.https:\/\/doi.org/10.1016/j.procir.2018.03.265], [Farshid, M., Paschen, J., Eriksson, T., & Kietzmann, J. (2018). Go boldly!: Explore augmented reality (AR), virtual reality (VR), and mixed reality (MR) for business. #emph[Business Horizons,] #emph[61]#h(0em)\(5), 657–663.https:\/\/doi.org/10.1016/j.bushor.2018.05.009], [Ge, Q., Li, Z., Wang, Z., Kowsari, K., Zhang, W., He, X., Zhou, J.& Fang, N. X. (2020). Projection micro stereolithography based 3D printing and its applications. #emph[International Journal of Extreme Manufacturing], #emph[2]#h(0em)\(2), 022004.], [ISO 128. (Retrieved 2021). #link("https://www.iso.org/ics/01.100.01/x/")[https:\/\/www.iso.org/ics/01.100.01/x/].], [ISO. (Retrieved 2021). #link("https://www.iso.org/home.html")[https:\/\/www.iso.org/home.html].], [Jammalamadaka, U., & Tappa, K. (2018). Recent advances in biomaterials for 3D printing and tissue engineering. #emph[Journal of Functional Biomaterials,] #emph[9]#h(0em)\(1), 22.https:\/\/doi.org/10.3390/jfb9010022], [Jezernik. (2003). A solution to integrate computer-aided design (CAD) and virtual reality (VR) databases in design and manufacturing processes. #emph[The International Journal of Advanced Manufacturing Technology], #emph[22]#h(0em)\(11–12). #link("https://doi.org/10.1007/s00170-003-1604-3")[https:\/\/doi.org/10.1007/s00170-003-1604-3].], [Keane, P. (May 2019). VR in CAD: Where are we now? #link("https://www.engineering.com/story/vr-in-cad-where-are-we-now")[https:\/\/www.engineering.com/story/vr-in-cad-where-are-we-now].], [Kridli, G. T., Friedman, P. A., & Boileau, J. M. (2021). Manufacturing processes for light alloys. In #emph[Materials, design and manufacturing for lightweight vehicles]#h(0em)\(pp. 267–320). Woodhead Publishing.], [Latif, K., Adam, A., Yusof, Y., & Kadir, A. Z. A. (2021). A review of G code, STEP, STEP-NC, and open architecture control technologies based embedded CNC systems. #emph[The International Journal of Advanced Manufacturing Technology], 1–18.], [Liu, Z., Zhang, H. C., Peng, S., Kim, H., Du, D., & Cong, W. (2019). Analytical modeling and experimental validation of powder stream distribution during direct energy deposition. #emph[Additive Manufacturing,] #emph[30], 100848.https:\/\/doi.org/10.1016/j.addma.2019.100848], [Ngo, T. D., Kashani, A., Imbalzano, G., Nguyen, K. T., & Hui, D. (2018). Additive manufacturing (3D printing): A review of materials, methods, applications and challenges. #emph[Composites Part b: Engineering,] #emph[143], 172–196.https:\/\/doi.org/10.1016/j.compositesb.2018.02.012], [Ogunsanya, M., Isichei, J., Parupelli, S. K., Desai, S., & Cai, Y. (2021). In-situ droplet monitoring of inkjet 3D printing process using image analysis and machine learning models. #emph[Procedia Manufacturing,] #emph[53], 427–434.https:\/\/doi.org/10.1016/j.promfg.2021.06.045], [Prud’homme van Reine, P. (2017). The culture of design thinking for innovation. #emph[Journal of Innovation Management,] #emph[5]#h(0em)\(2), 56–80.https:\/\/doi.org/10.24840/2183-0606\_005.002\_0006], [Shahrubudin, N., Lee, T. C., & Ramlan, R. (2019). An overview on 3D printing technology: Technological, materials, and applications. #emph[Procedia Manufacturing,] #emph[35], 1286–1296.https:\/\/doi.org/10.1016/j.promfg.2019.06.089], [Spasova, N., & Ivanova, M. (2020). Towards augmented reality technology in CAD/CAM systems and engineering education. In #emph[The international scientific conference eLearning and software for education] (vol. 2, pp. 496–503). " Carol I" National Defence University.], [Standards Australia, AS1100.101–1992 (1992).], [Tornincasa, S., & Di Monaco, F. (2010, September). The future and the evolution of CAD. In #emph[Proceedings of the 14th international research/expert conference: trends in the development of machinery and associated technology] (vol. 1, No. 1, pp. 11–18).], [Williams, R. A. (1993). #emph[Engineering drawing handbook]. Standards Australia.], [Wong, K. (2019, December). Is AR/VR ready to go beyond visualization? #link("https://www.digitalengineering247.com/article/is-ar-vr-ready-to-go-beyond-visualization/cad")[https:\/\/www.digitalengineering247.com/article/is-ar-vr-ready-to-go-beyond-visualization/cad].], [Xometry (Retrieved 2020, May 27). #link("https://xometry.eu/en/choosing-right-file-formats-for-manufacturing/")[https:\/\/xometry.eu/en/choosing-right-file-formats-for-manufacturing/].])
#biohead()
#authorname[Eddi Pianca]
Eddi Pianca 是堪培拉大学助理教授、工业设计学科负责人，讲授工业设计课程，开展研究工作并指导博士生。他在高级 CADD/CAM、以用户为中心的设计、人机工程学、高性能复合材料设计以及设计技术进步方面具有研究兴趣和实践经验。他通过为工业设计课程开展基于行业的项目，与业界保持着紧密联系。Eddi 拥有堪培拉大学博士学位，研究方向为复杂全身运动活动的设计与仿真。在进入堪培拉大学之前，他曾任职于澳大利亚民航局（机械设计办公室经理）、澳大利亚堪培拉的 Electronics Research Australia（设计计算机设备），以及澳大利亚悉尼的通用电气公司（工业设计师，照明研发部门）。他还拥有堪培拉大学工业设计学位和澳大利亚堪培拉 ACT TAFE 颁发的机械工程证书。

