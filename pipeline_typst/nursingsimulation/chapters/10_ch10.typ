#import "../template.typ": *
#import "../figures.typ": *

#chap(10, [虚拟现实在高等医疗教育解剖学教学中的应用])

#byline([K. 奥塞克亚尔（K. Aasekjær）　B. 耶斯达尔（B. Gjesdal）　I. 罗森伯格（I. Rosenberg）　L. P. 博维姆（L. P. Bovim）])

#affil([挪威西部应用科学大学（HVL）健康与社会学院，挪威卑尔根。电子邮箱：kaaa\@hvl.no；Katrine.Aasekjer\@hvl.no；Beate.Eltarvag.Gjesdal\@hvl.no；ivro\@hvl.no；L. P. 博维姆：豪克兰大学医院能源中心，卑尔根，Lars.Peder.Vatshelle.Bovim\@hvl.no])

#sec([引言])

技术的实施与使用在高等教育中并非新现象，因为技术使用创造了涉及教学思考与规划的新可能性与挑战 [1]。由于使用数字技术学习可以在教育中提供更广泛的变化，并为职业生涯提供训练，整个社会日益实施和采用新技术 [1, 2]。技术使用可以增强学生兴趣，并为他们理解复杂信息与现象提供更好条件 [1]。

医疗质量与患者安全在医疗系统中处于优先地位，基于证据的健康教育对于确保照护质量与患者安全很重要 [3]。临床实践处于持续变化之中，导致对学生胜任力与临床技能的要求不断提高。高等教育在知识转化以及增强学生胜任力与临床技能方面发挥重要作用 [4]。在高等教育中，技术实施增强了以更高效、更多样化和更可视化方式教授学生更复杂概念的可能性 [5]。复杂学科的一个例子是解剖学的教学与学习。解剖学被认为是医学与医疗教育中的一门基础科学，解剖知识对于发展技能和成为有胜任力的实践者很重要 [5–8]。

解剖学是一门视觉化、三维（3D）的科学，传统上在高等教育中通过书本中的二维呈现（图片）和课堂教学来教授。虚拟现实（VR）是一种被认可的用于探索和体验三维的可视化技术。许多系统综述指出，VR 等技术可以增强学习动机，并保持知识与深度学习 [9–13]。本章概述 VR 的不同方面及其在提高高等教育解剖学教学质量方面的潜在相关性。我们还提供在挪威情境下本科与硕士层面开发与实施基于 VR 的解剖学教学的实际见解。

#sec([虚拟现实：“是什么”与“为什么”])

VR 被定义为“一种允许用户与计算机模拟环境（无论是真实还是想象的环境）互动的技术” [14]，并越来越被视为促进虚拟学习的高显著性、动机性和安全环境的可行界面 [15, 16]。然而，科学文献中 VR 的定义差异很大，涵盖范围广泛的技术。简言之，它从经典的非沉浸式桌面系统（PC、Mac\®、PlayStation\®），可选配或不配运动追踪（Nintendo Wii\® 与 Microsoft Kinect\®），到沉浸式 CAVE 系统（多个大型投影面）以及头戴式显示器（HMD）系统（HTC Vive\® 与 Oculus Rift\®）[17]（图 1）。由于技术进步以及优先发展此类系统的意愿，CAVE 系统变得更加常见 [17]。然而，本章关注头戴式显示器（HMD）系统的使用。使用 HMD 时，用户通过佩戴双眼各有屏幕的护目镜沉浸于虚拟环境。护目镜利用传感器向软件提供关于用户位置与运动的精确信息。与沉浸程度较低的系统相比，HMD 系统还有一个额外优势，即让学生能够在环境中实际走动，并与物体互动、从不同角度探索和移动物体。

沉浸感涉及计算机模拟环境在多大程度上有效取代对真实世界的感知，使学生通过感觉运动 contingencies 感知环境 [18]，这意味着学生的学习由虚拟环境中的刺激与行动塑造。在此背景下，值得注意的是 360° 照片和视频形式的虚拟体验与计算机生成的 VR 环境（虚拟环境，VE）之间的区别。由 360° 相机拍摄的照片或视频可以在头戴式显示器（HMD）系统中观看，使学生能够视觉上探索周围环境。然而，这种探索受限于拍摄时相机所处的空间位置，事件与互动的时间线是预先确定的。虚拟环境基于 3D 模型，HMD 系统的位置与运动被转换到虚拟环境中，从而使学生能够在环境中移动，从所有位置和角度观看周围环境。在 VE 中，事件与互动的时间线不一定是预先确定的，因为 3D 模型可以生成用于持续互动。

在西部应用科学大学（HVL）健康与社会学院，我们已在解剖学教学中实施基于头戴式显示器（HMD）的 VR，使学生能够进入合成的解剖环境。我们使用商业可得的 VR 软件，其中包含超过 4500 个解剖结构，学生可以与之互动（解剖）全部结构，从全身结构或预定义子结构开始 [19]。

#figcetz("1", [不同类型的 VR 系统。], fig-vr-types, width: 96%)

#sec([高等教育中的解剖学教学])

构建关于解剖结构以及不同骨骼、肌肉、神经等如何定位与相互关系的知识，是医学与护理学生都认为困难或具有挑战性的事情 [1]。传统上，我们健康科学项目中的解剖知识教学通过讲座和书本中的二维图片介绍给学生。原始研究与系统综述都报告，学生认为学习解剖学困难且具有挑战性 [5–8]。学生学习解剖学时最突出的挑战是识别解剖结构并理解不同结构之间的空间关系 [6]。理解和感知空间维度以及理解人体结构如何相互关系的能力，使用二维资源很难学习，而解剖结构是三维的 [13]。实际解剖知识与空间解剖知识已被证明在使用三维方法而非二维方法时有所增加 [13]。

学习概念认为，学习者必须在教育过程中发挥重要作用，这体现为协作学习，即学生与同伴协作时变得更积极、对自己的学习更负责，并实现学习目标 [1, 20]。小组协作的一个重要前提是分享知识与专长，以及学生能够向彼此和自己解释推理。促进这种知识的认知重构、互动以及小组内积极关系至关重要 [21–23]。共同工作还有助于通过问题解决与即时反馈发展社会胜任力，并为学生职业生涯做准备，因为协作是实现医疗质量的基本核心胜任力 [24, 25]。

#sec([VR 作为高等教育解剖学学习的一部分：实践洞察])

系统综述报告，VR 的使用对学生理解空间与结构解剖的能力有积极影响 [3]，并可能是增强学生解剖知识水平的有效资源 [5]。在解剖学教学中使用 VR 的另一个重要优势是能够创造逼真的学习环境，增强学生动机与情境学习 [4]。将 VR 引入解剖学教学的另一个原因是可能实现从以教师为中心和被动学习（讲座）转向互动、以学生为中心和探索性的学习，即协作学习。

自 2018 年以来，挪威西部应用科学大学（HVL）健康与社会学院一直在放射学本科项目与助产学硕士项目中开发并实施解剖学教学中的 VR。学院的战略目标是实施和加强使用不同学习活动与技术工具相结合，以增强提供定制化和灵活教育的能力 [26]。通过在教学中使用数字工具和更协作的方法，我们的主要目标是增强学生的学习成果、提高学习动机，并因此提高教学质量。

在解剖学学习中实施 VR 是一个渐进过程，始于在一年级放射学学生中使用商业可得软件 3D Organon VR [19] 的试点。学生以三至四人的小组测试设备，其中一名学生使用 HMD 系统进入虚拟环境，其他学生通过桌面显示器观察 VE。每次试点环节持续 60 分钟，最后以问卷评估在 VR 中学习解剖学的体验、软件设备的使用，以及他们对 VR 作为放射学学习中解剖学可能学习资源的看法。我们还通过参与观察和对话收集数据。

数据表明，学生认为 VR 环节对学习具有刺激性和激励性。我们还体验到，环节期间小组内讨论与协作增加，学生报告发现了使用二维学习资源未能获得的解剖结构与连贯性。试点项目数据提供了关于学生如何体验 VR 环境的宝贵知识。学生报告，他们更喜欢具体任务与指导，以在虚拟环境中实现学习。他们报告，如果被留在 VE 中而没有环节说明或目标，会感到不确定且独立性较低。我们利用这一反馈开发了一本主题练习册，引导学生了解相关结构，包括小组讨论练习，帮助学生口头使用解剖学术语，并得到试点学生的积极回应。我们体验到，学生与教师都需要熟悉技术，以增强技术潜力，进而增强解剖学学习。

由于试点项目的积极反馈与经验，学院在校园模拟与训练中心建立了 SimArena VR 实验室，共包括七套 HMD 设备。自那以后，我们建立了两种在高等教育解剖学教学中使用 VR 的方法：作为整合学习资源的基于 VR 的解剖学，以及基于 VR 的医学模拟。

#subsec([作为整合学习资源的基于 VR 的解剖学])

在放射学本科项目中，基于 VR 的解剖学教学被用作若干数字学习资源之一，与使用增强现实（AR）模型的移动应用、视频讲座以及同学录像并行。VR 作为课堂教学与书籍的补充，但并未取代这些学习资源。这一教学策略基于以下理论：当学生与同伴一起工作以生成自己的知识，并受到各种学习策略激励时，学习得以建构 [27]。

将 VR 实施到本科项目中需要教学论与教育学两方面的思考与规划，我们使用了教学关系模型，该模型强调内容、学习目标、环境、学习活动、学习条件与评价之间的关系 [28]。在精心规划和开发的课程中，该模型六个不同因素之间具有良好的连贯性与一致性。

课程计划聚焦学生项目结束时预期达到的基本知识、技能与一般胜任力 [29]，而高等教育中的学习目标（LO）基于知识、技能与一般胜任力的预定义结构。在实施 VR 时，我们必须考虑学生在解剖课程期间以及结束时的学习成果。为实现这一点，我们将解剖学教学分为不同主题，例如骨骼系统、神经系统与胃肠系统，并将虚拟环境中的解剖学学习组织为不同主题。学生按照解剖学教学大纲阅读清单的结构学习解剖学，从而为学生创造熟悉的环境。

每个主题以相似方式呈现，包括一次课堂讲座、独立工作和作业。主题讲座在新主题开始时进行，用于概述下一主题最相关的学习成果，随后讲解可用于独立工作的相关工具。作业时间安排在主题讲座后一周。作业主要聚焦“一般胜任力”，包括具有实际相关性的小组作业，学生必须以书面和口头形式表达对学科的专业解剖知识。这些作业在虚拟环境中完成，以增强学生对空间解剖结构的知识与理解。

通过将解剖学分为不同主题，我们可以通过使不同教学技术适应内容来增强学生对空间解剖学的理解。过去，我们体验到学生在理解不同解剖结构之间关系的内容方面存在困难；但在 VR 作业环节中，学生更积极、协作更多，并在讨论中使用更精确的解剖语言。我们还体验到教师角色已从讲授者转变为引导者。

我们决定将 VR 实施到放射学课程中，与每个学生在每个主题上的不同作业相联系，并根据试点发现将学生的任务与指导输入虚拟环境。每个放射学班级约有 30 名学生，所有学生都有 60–120 分钟在 VR 中完成作业与任务。虽然投入 VR 的时间可观，但学生评价以及与知识和技能相关的积极体验，是在这种环境中继续使用 VR 的主要原因。或者，可以将 VR 作为单独的教学工具提供给学生，但我们的经验表明，学生对 VR 环境并不十分熟悉，必须有人在場、促进讨论并支持实践任务，基于 VR 的方法才能在解剖学学习中具有价值。

放射学学生的一个典型作业是拿到一张二维图像，熟悉并讨论局部解剖学，以理解结构如何投射到身体上。在这些小组讨论中，要求学生口头参与。学期初，在学生与引导者尚未更熟悉之前，我们注意到使用 HMD 的学生会发起讨论，而他们的同学往往保持沉默。学生报告说，他们不确定医学术语的发音，害怕向其他学生暴露自己的局限。被观察的意识可能限制他们，因为我们的许多学生刚从中学毕业，习惯于在口头讨论中被评价。因此，我们必须在每个学期开始时建立安全积极的学习环境，帮助学生将教师视为引导者而非评价者。

为建立安全学习环境，学生必须在相同学习条件下工作。因此，我们投入大量时间与资源，让学生熟悉虚拟环境中使用的技术。当学生群体中技术掌握水平存在很大差异时，我们体验到技术技能较少的学生会退出学习活动与任务，变得被动并高度依赖教师在场。因此，在每门课程开始时留出足够时间完成相对基础的任务很重要，确保所有学生掌握学习条件后再进入更高级主题。

学生通常通过笔试展示解剖学知识与一般胜任力。将 VR 引入解剖学课程后，我们改变了考试，使学生也能展示技能。现在考试包括书面部分和视频提交，学生在视频中进行口头展示，呈现其知识与技能。通过结合不同评价方法，学生可以展示深入知识，而不仅仅是记住结构与解剖定义。

将 VR 实施到放射学本科项目中，为在我们学院其他项目中进一步开发与实施 VR 提供了宝贵知识与经验。助产项目与放射学项目密切合作，学习其经验，并有机会进一步发展高等教育中 VR 的使用。不同教育项目之间的知识交流带来了 VR 在教育中不同的使用方式。

#subsec([助产中的基于 VR 的医学模拟])

在助产学硕士项目中，我们建立了一个基于 VR 的医学模拟环节，聚焦女性骨盆、胎儿与子宫肌肉之间的关系。与其他医学和医疗项目一样，助产士与助产学生需要深入的解剖知识，尤其是女性骨盆解剖与胎儿。助产士必须具备正确胜任力，以促进妊娠、分娩与产后照护的正常过程，解剖知识是发展这些临床技能与胜任力的众多基石之一 [30]。鼓励分娩期的生理过程需要对女性骨盆、子宫收缩与胎儿之间相互作用的深入理解。为学习这些技能，助产学生需要具体、情境上有意义的学习情境，以改进临床推理、批判性思维与问题解决技能，并通过这些学习策略增加知识 [31]。

为激发对女性骨盆以及胎儿通过产道旋转的知识与理解，我们发现 VR 是一种合适的学习方法。使用这一工具，我们可以以传统课堂环节不可能实现的方式展示女性骨盆、胎儿与子宫肌肉之间的关系。使用 HMD 使学生能够仅通过采取胎儿视角从骨盆入口向下看入盆腔，就能跟随胎儿通过产道的旋转。3D 效果对教学已变得至关重要，它用虚拟印象尽可能取代感觉印象，并创造作为胎儿真实置身于女性骨盆中的幻觉。给学生的任务是一名临产妇女，在 VR 环节中，助产学生跟随该妇女与胎儿经历产程的不同阶段。学生两人一组合作，讨论并探索解剖结构，使用正确解剖术语，并反思应启动哪些操作以促进生理性分娩。教学以同伴间的讨论与批判性思维实施，展示女性骨盆中包含哪些骨骼、肌肉、神经、血管与结构。一旦识别这些要素，学生就展示胎儿先露部如何相对于实际女性解剖结构或骨骼定位。在整个环节中，教师作为知识引导者参与并投入讨论。

#subsec([模拟期间的教学策略])

高等教育学生对数字资源和虚拟环境中学习的经验各不相同，他们需要在学习使用 VR 设备的同时学习 VR 中的知识。因此，提供一种学习模型很重要，使学生能够同时探索头戴式显示器（HMD）系统并学习解剖学。考虑到这一点，我们将虚拟现实教室中的环节设计为助产学生的逐步学习体验。第一次进入 VR 实验室之前，他们观看与将在虚拟环境中遇到的相同解剖结构的视频，以便准备并通过多项选择和拖放作业测试知识。此外，我们给他们关于如何使用数字工具的书面指导，使他们在进入学习环境之前熟悉 VR 规则。通过在 VR 中构建教学的脚手架模型，我们逐步建立在学生先前经验之上。结构化的学习脚手架在每个阶段为参与者获得数字学习专长提供必要支持与发展。脚手架通常指为完成学习者原本可能无法完成的任务而提供的临时支持 [32]。

在引入虚拟世界的过程中，通过逐步建立学生的技能与胜任力，我们体验到学生很快就能使用 VR 构建解剖学知识与理解。学生第一次环节后的即时反馈以词云形式呈现（图 2）。

在首次介绍 VR 教室之后，下一次学生参加解剖学讲座并进入 VR 教室时，他们已经熟悉设备，可以专注于更高级的解剖作业，从而增强知识与技能。学生被分配一项涉及分娩开始时临产妇女的任务。在任务这一阶段，学生必须找到骨盆结构并说出女性骨盆骨骼名称，界定骨盆入口以及真骨盆与假骨盆的边界。为理解女性骨盆与胎儿之间的关系，学生必须界定胎儿头部在女性骨盆中通常采取的位置。这一讨论提供了关于横位、斜位与前后位的宝贵知识与理解。学生还发现骨盆缘或入口的含义，以及骨盆是一个有出口的腔，因为他们可以向下看入骨盆。从不同角度检查解剖结构的机会使学生能够同时采取胎儿视角和助产士视角来看待骨盆入口与出口，从而增强解剖理解。除了讨论和反思胎头定位之外，他们还反思胎头俯屈以实现最小直径通过骨盆入口进入盆腔。这一讨论使学生深入理解胎儿如何旋转并调整自身沿产道下降。

完成关于女性骨盆与胎儿位置的任务后，学生根据妇女的宫缩获得关于产程进展的进一步信息。然后学生讨论子宫肌肉以及该肌肉如何影响胎儿旋转的生理学，以及哪些观察与行动支持正常产程进展。在 VR 软件中，学生将肌肉层添加到骨盆骨骼上，特别关注肛提肌、尿生殖三角与肛门三角区域，以及内、外括约肌。与同学合作，他们识别肛提肌包含的肌肉，并讨论胎头进入肛提肌时的旋转。这一讨论使学生能够理解胎头从横位旋转到斜位，最终在子宫肌肉与肛提肌帮助下以枕前位到达骨盆出口。通过旋转的可视化，学生更熟悉局部解剖学，以及如何使用前、后、深、浅、下、上、内侧和外侧等正确解剖术语进行定位。除了理解胎儿旋转，学生还旋转骨盆并抬起骨盆，以便从不同角度研究解剖结构。VR 软件中的这一可能性使学生更好地理解肌肉的不同层次，并增强对深层与浅层肌肉概念的理解。学生还发现肛提肌与尿生殖三角和肛门三角的关系，以及肛提肌与内、外括约肌的邻近关系。使用虚拟现实以及从不同角度观察骨盆肌肉的可能性，帮助学生理解骨盆肌肉的三维结构。在分娩过程中同时采取胎儿与助产士视角的能力，增强了学生对促进生理性分娩的干预措施以及减少会阴创伤干预措施的理解。通过将与促进生理性分娩相关的不同主题和临床实例纳入解剖学讨论，我们体验到学生理解增强。临床实例与助产项目中其他解剖相关主题相结合，似乎增强了对“为什么解剖知识对成为有胜任力的实践者很重要”的理解。研究表明，将相关临床实例与复杂主题相结合可以增加知识与理解，并增强学生对为什么该主题值得学习的意识 [33]。

在理解女性骨盆的骨骼与肌肉后，学生随后被要求添加产道涉及的神经。然后学生可以可视化神经分支如何与骨盆肌肉相连。学生讨论硬膜外麻醉将放置在哪个水平，并识别可能受硬膜外麻醉影响的神经。横跨肛提肌的神经分支图像帮助学生理解临产妇女直立位的价值。此外，他们讨论分娩期间营养与液体的意义，因为肌肉在促进生理性分娩中发挥重要作用。在任务这一部分，学生被要求找到重要解剖标志——坐骨棘（spina ischia）及相关阴部神经（nervus pudendus）。学生讨论如何进行阴道检查并给予阴部麻醉以阻滞阴部神经。得益于 VR 的空间能力，他们识别盆腔两侧的坐骨棘，并理解如何在实际情境中定位以找到坐骨棘及相关神经。从上方和下方检查坐骨棘，学生发现阴道检查时必须向后、向外侧进入阴道才能识别坐骨棘。这在书本二维图片或课堂讲座中很难看出。识别坐骨棘后，讨论盆腔中胎儿位置与先露高低，并向学生展示从横位到斜位的旋转。再次将女性骨盆与胎儿位置结合在盆腔中，增强学生对分娩机转的理解。

VR 教室中协作任务的最后一步是胎儿头部与身体的实际娩出。学生可视化胎头从横位到前后位的旋转。任务期间，佩戴 VR 眼镜的学生聚焦于沿产道的胎儿视角，使学生理解骨盆是空间性的，具有入口、腔与出口。通过在这个腔中导航，学生可以看到不同骨骼、肌肉与神经如何相互关联，以及这些不同解剖结构如何作为一个整体运作。他们讨论并反思促进正常分娩的不同干预措施，并通过解剖学学习发现不同干预措施与理解胎儿及女性骨盆解剖生理学之间的重要关系。教学环节期间，学生以小组合作。这是一种有意的教学方法。我们还认识到解剖学是复杂的学习，需要通过讨论与解释进行反思。为确保小组内互动质量与深度学习，学生与已经认识的同学配对。教师在 VR 教室中担任引导者，参与讨论与知识交流。学生报告，小组活动创造了安全的知识分享环境，与同伴合作比独自工作更有帮助，因为学科内容复杂。学生在 VR 教室中同时互动时体验到理解增强，产生共同感。学生还报告，教师作为讨论伙伴而非知识传递者的在场与可得性，促进了小组内知识交流。

#figblock("2", [学生参加 VR 环节后的体验词云（据原书词云重译）。], fig-wordcloud)

#sec([总结])

本章提供了两个将虚拟现实整合到学生解剖学教学中的实例。两种方法都需要在规划解剖学讲座时系统利用学生学习成果。技术根据学习成果量身定制，使学生获得为未来职业和临床实践做好准备的知识与技能。通过关注学生学习，并结合学习活动与协作，技术帮助学生获得理解与知识。

#refhead()
#reflist2(
  [Männistö M, Mikkonen K, Kuivila HM, Virtanen M, Kyngäs H, Kääriäinen M. Digital collaborative learning in nursing education: a systematic review. Scand J Caring Sci. 2020;34(2):280–92.],
  [Ministry of Education and Research. Digitaliseringsstrategi for universitets-og høgskolesektoren 2017-2019.],
  [Motola I, Devine LA, Chung HS, Sullivan JE, Issenberg B. Simulation in healthcare education: a best evidence practical guide. AMEE Guide No. 82. Med Teach. 2013;35:e1511–30.],
  [Yeun EJ, et al. Attitudes towards simulation-based training in nursing students: an application of Q methodology. Nurse Educ Today. 2014;34(2014):1062–8.],
  [Moro C, Stromberga Z, Raikos A, Stirling A. The effectiveness of virtual and augmented reality in health sciences and medical anatomy. Anat Sci Educ. 2017;10:549–59. https://doi.org/10.1002/ase.169.],
  [Cheung CC, Bridges S, Tipoe GL. Why is anatomy difficult to learn? The implications for undergraduate medical curricula. Anat Sci Educ. 2021;14(6):752–63. https://doi.org/10.1002/ase.2071.],
  [Yammin K, Violato C. The effectiveness of physical models in teaching anatomy: a meta-analysis of comparative studies. Adv Health Sci Educ. 2016;21:883–95. https://doi.org/10.1007/s10459-015-9644-7.],
  [Triepels CPR, Smeets CFA, Notten KJB, Kruitwagen RFPM, Futters JJ, Vergeldt TFM, VanKujik SMJ. Does three-dimensional anatomy improve student understanding? Clin Anat. 2020;33:25–33. https://doi.org/10.1002/ca.23405.],
  [Moro C, Birt J, Stromberga Z, Phelps C, Clark J, Glasziou P, Scott AM. Virtual and augmented reality enhancements to medical and science student physiology and anatomy test performance: a systematic review and meta-analysis. Anat Sci Educ. 2020;14(3):368–76.],
  [Di Natale AF, Repetto C, Riva G, Villani D. Immersive virtual reality in K-12 and higher education: a 10-year systematic review of empirical research. Br J Educ Technol. 2020;51(6):2006–33. https://doi.org/10.1111/bjet.13030.],
  [Zhao Z, Xinliang X, Jiang H, Ding Y. The effectiveness of virtual reality-based technology on anatomy teaching: a meta-analysis of randomized controlled studies. BMC Med Educ. 2020;20:127. https://doi.org/10.1186/s12909-020-1994.],
  [Kavanagh S, Luxton-Reilly A, Wuensche B, Plimmer B. A systematic review of virtual reality in education. Themes Sci Technol Educ. 2017;10(2):85–119.],
  [Yammin K, Violato C. A meta-analysis of the educational effectiveness of three-dimensional visualization technologies in teaching anatomy. Anat Sci Educ. 2014;8(6):525–38. https://doi.org/10.1002/ase.1510.],
  [Science Daily. Virtual reality. 2021. http://www.sciencedaily.com/terms/virtuar_reality.htm.],
  [Dickstein R. Rehabilitation of gait speed after stroke: a critical review of intervention approaches. Neurorehabil Neural Repair. 2008;22(6):649–60.],
  [Willoughby K, Dodd K, Shields N. A systematic review of the effectiveness of treadmill training for children with cerebral palsy. Disabil Rehabil. 2009;31(24):1971–9.],
  [Waller D, Hodgsom E. Sensory contributions to spatial knowledge of real and virtual environments. In: Human walking in virtual environments. Berlin: Springer; 2013. p. 3–26.],
  [Slater M, Sanchez-Vives MV. Enhancing our lives with immersive virtual reality. Front Robot AI. 2016;3:74. https://doi.org/10.3389/frobt.2016.00074.],
  [Medis Media. 3D organon. 2021. https://www.3dorganon.com.],
  [Shea P, Bidjerano T. Community of inquiry as a theoretical framework to foster “epistemic engagement” and “cognitive presence” in online education. Comput Educ. 2009;52(3):543–53. https://doi.org/10.1016/j.compedu.2008.10.007.],
  [Wilson KJ, Brickmann P, Bramie CJ. Group work. Evidence-based teaching guides. CBE Life Sci Educ. 2018;17:fe1, 1–5.],
  [Zhang J, Cui Q. Collaborative learning in higher nursing education: a systematic review. J Prof Nurs. 2018;34:378–88. https://doi.org/10.1016/j.profnurs.2018.07.007.],
  [Scager K, Boonstra J, Peeters T, Vulperhorst J, Wiegant F. Collaborative learning in higher education: evoking positive interdependence. CBE Life Sci Educ. 2016;15:ar69. 1–9. https://doi.org/10.1187/cbe.16-07-0219.],
  [Singh K, Bharatha A, Sa B, Adams OP, Majumder AA. Teaching anatomy using an active and engaging learning strategy. BMC Med Educ. 2019;19:149. https://doi.org/10.1186/s12909-019-1590-2.],
  [Iqbal MP, Velan GM, O’Sullivan AJ, Balasooriya C. The collaborative learning development exercise (CLeD-EX): an educational instrument to promote key collaborative learning behaviours in medical students. BMC Med Educ. 2020;20:62.],
  [Western University of Applied Science. Faculty of Health and Social Sciences, strategy 2019-2023. 2019. https://www.hvl.no/contentassets/7dba7b7ca0274168bd07338dfe354bd3/fakultetsstrategi-for-fhs-2019-2023-.pdf. Accessed 27 Aug 2021.],
  [Weyhe D, Uslar V, Weyhe F, Kaluschke M, Zachmann G. Immersive anatomy atlas-empirical study investigating the usability of a virtual reality environment as a learning tool for anatomy. Front Surg. 2018;5:73. https://doi.org/10.3389/fsurg.2018.00073.],
  [Bjørndal B, Lieberg S. Nye veier i didaktikken?: en innføring i didaktiske emner og begreper. Oslo: Aschehoug; 1978.],
  [Kennedy D, Hyland A, Ryan N. Writing and using learning outcomes. Cork: Cork University; 2007. (A free net resource).],
  [International Confederation of Midwives ICM. Essential competencies for basic midwifery practice. 2019. https://www.internationalmidwives.org/assets/files/general-files/2019/10/icm-competencies-en-print-october-2019_final_18-oct-5db05248843e8.pdf.],
  [Lathrop A, Winningham B, VandeVusse L. Simulation based learning for midwives: background and pilot implementation. J Midwifery Womens Health. 2007;52(5):492–8.],
  [Van de Pol J, Volman M, Beishuizen J. Scaffolding in teacher-student interaction: a decade of research. Educ Psychol Rev. 2010;22:271–96. https://doi.org/10.1007/s10648-010-9127-6.],
  [Davies CR, Bates AS, Ellis H, Roberts AM. Human anatomy: let the students tell us how to teach. Anat Sci Educ. 2013;7:262–72. https://doi.org/10.1002/ase.1424.],
)
