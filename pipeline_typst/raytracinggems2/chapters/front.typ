#heading(level: 1, outlined: false, bookmarked: false)[扉页]
#block(width: 100%)[
#set par(first-line-indent: 0pt, justify: false, leading: 0.8em, spacing: 0.5em)
#align(center)[
#text(size: 20pt, weight: "bold")[光线追踪精粹 II]
#v(0.2cm)
#text(size: 12pt)[基于 DXR、Vulkan 与 OptiX 的下一代实时渲染]
#v(0.3cm)
#text(size: 10.5pt)[Adam Marrs、Peter Shirley、Ingo Wald 编]
#v(0.2cm)
#text(size: 9.5pt)[分篇编辑：Per Christensen、David Hart、Thomas Müller、Jacob Munkberg、Angelo Pesce、Josef Spjut、Michael Vance、Cem Yuksel]
]
]

#pagebreak()
#heading(level: 1, outlined: false, bookmarked: true)[版权与许可]
#block(width: 100%)[
#set par(first-line-indent: 0pt, justify: true, leading: 0.75em, spacing: 0.5em)
#set text(size: 9.2pt)
光线追踪精粹 II：基于 DXR、Vulkan 与 OptiX 的下一代实时渲染

Ray Tracing Gems II: Next Generation Real-Time Rendering with DXR, Vulkan, and OptiX

编者：Adam Marrs、Peter Shirley、Ingo Wald；分篇编辑：Per Christensen、David Hart、Thomas Müller、Jacob Munkberg、Angelo Pesce、Josef Spjut、Michael Vance、Cem Yuksel。

ISBN：978-1-4842-7184-1（平装）；978-1-4842-7185-8（电子版）。DOI：10.1007/978-1-4842-7185-8。© 2021 NVIDIA。Apress / Springer Nature。

开放获取：本书依据 Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International License（CC BY-NC-ND 4.0，http://creativecommons.org/licenses/by-nc-nd/4.0/）授权，可在署名、非商业、不改编条件下自由复制与分发。除非另有说明，书中图片与其他第三方材料均含于本书的 Creative Commons 许可内；如需超出许可范围使用，须另行取得版权持有人许可。

本书为中文译本，仅供学习交流；原文及图版权归原作者与 NVIDIA 所有。封面原图由 NVIDIA 设计。
]

#pagebreak()
#heading(level: 1, outlined: false, bookmarked: true)[前言]
#block(width: 100%)[
#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
2018 年，实时光线追踪进入消费级 GPU 硬件，并迅速成为未来图像生成的关键组成部分。三年后的今天，第二代硬件已经面世，主流游戏主机支持光线追踪，跨平台 API 标准也已确立，推动更广泛的采用。开发者与研究者忙于发明（并重新发明）算法，以利用这些进步带来的新可能；本书所呈现的，正是这一过程中发现的"宝石"。

在深入宝库之前，请先注意：与本书相关的补充代码及其他材料可经 http://raytracinggems.com 获取；本书全部内容均为开放获取，你可以自由复制与再分发任何章节或全书，前提是适当署名且不用于商业用途，具体许可为 Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International License（CC-BY-NC-ND）。

编写这样一部文集是一种集体信念：相信作者、编辑、出版商与进度安排能共同为读者奉上有价值的成果。通常情况下这已属不易，而过去一年半却绝非"正常"。本书的征稿发布于 2019 年 11 月末，恰逢新冠病毒在亚洲出现；此后 18 个月，百年一遇的大流行席卷全球，影响触及每一个人，且尚未结束。我们怀着疫情终将被克服的信念推迟了本书；随着时间推移，疫苗研发突飞猛进，隔离中的远程工作成为生活新常态，作者们重新开始书写计算机图形学。结果，本书完全在隔离期间写成。衷心感谢作者们的热情、投入与信念，使本书在非凡环境下成为可能。

还要感谢使本书得以问世的人们。没有 Jaakko Haapasalo、Charlotte Byrnes、Eric Haines 与 Tomas Akenine-Möller，本书不可能完成。感谢 Ankit Patel、Ethan Einhorn、Peter Harrison、Fredrik Liljegren、Eric Reichley 与 Ilkka Koho 在融资、市场与伙伴协调方面的努力。特别感谢 Natalie Pao、Susan McDermott 与 Apress 全体团队在环境剧变中的坚韧；感谢 Steven Hendricks 与 Fineline Graphics & Design 团队快速高质量地完成全书插图。感谢 Craig Hynes、Alexey Panteleev、Amanda Lam 与 Jennifer Reyburn 负责封面设计、内页版式与全书视觉设计。创作封面作品《Marbles at Night》的 NVIDIA Creative 团队包括 Gavriil Klimov（创意总监）、Jacob Norris（首席环境美术）、Andrej Stefancik（高级三维美术）、Gregor Kopka（首席三维美术）、Artur Szymczak（高级灯光美术）、Chase Telegin（技术美术）、Alessandro Baldasseroni（首席三维美术）、Fred Hooper（首席特效美术）与 Ilya Shelementsev（高级三维美术）。

特别感谢慷慨为特别版封面创作内容的伙伴：Ubisoft（《看门狗：军团》）的 Patrick Ingoldsby、Fotis Prasinis、Matthew Mackillop、Kenny Lam 及团队；Epic Games（《堡垒之夜》）的 Paul Oakley、Scott James、Jon Kiker、Laura Schreiber 及团队；Remedy Games（《控制》）的 Tatu Aalto、Mikko Orrenmaa 及团队；id Software（Quake II RTX）。

最后，特别感谢我们出色的分篇编辑团队——Per Christensen、David Hart、Thomas Müller、Jacob Munkberg、Angelo Pesce、Josef Spjut、Michael Vance 与 Cem Yuksel——细致审阅、编辑与指导。

#align(right)[——Adam Marrs、Peter Shirley、Ingo Wald#linebreak()2021 年 6 月]
]

#pagebreak()
#heading(level: 1, outlined: false, bookmarked: true)[序言]
#block(width: 100%)[
#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
#text(weight: "bold")[Andrew Glassner 与 Ignacio Llamas]

"全局思考，局部行动。"这一理念由城市规划师 Patrick Geddes 于 1915 年提出 [4]。它引导我从本地独立商店购物、偏好附近种植的食物；百余年过去，它不仅仍指引我，也指引社会活动家、环保主义者与用计算机制作图像的人们。

在 Jim Kajiya 1986 年开创性的渲染方程论文 [3] 之前，图像渲染是一堆各自以不同方式啃苹果的算法。渲染方程整齐地组织并描述了图像渲染核心的两个基本操作：求到达某点的光，以及求离开该点沿给定方向的光。求解所需信息从整个环境中全局收集，最终解在着色点局部计算——即"全局收集，局部着色"。

对《光线追踪精粹 II》的明智读者而言，渲染方程的重要特性是：它是一个积分方程，可用一组点样本数值求解。当我们思考求某点入射光的问题时，光线追踪是找到这些样本的显然而优雅的方式。

等等，这样说并不公平。"显然"一词暗示所有聪明人都会立刻想到并一致同意；称某事"显然"意味着若你没立刻想到、没与大家一致，就不聪明。它是个惩罚性的词，像"直观"一样。

本书所讲的光线追踪对古希腊人并不显然，而他们和今天任何人一样聪明。想想约公元前 440 年出生的希腊哲学家恩培多克勒，他提出万物由土、气、火、水组成；因为一切由这些元素的混合（或混合变化）形成，就必须有东西进行混合与变化——由另外两种力量承担：爱使元素结合，争使元素分离。

今天不太为人所知的是恩培多克勒的光学理论，即发射说（extramission theory）：我们能看见世界，始于每人头颅内燃烧的火；睁开眼时，火光以射线形式从眼中射出，照亮眼前世界 [2]。本质上，发射说认为我们是人形手电筒：射向环境的光从周围物体反射回眼睛，于是看见世界。柏拉图相信发射说，甚至托勒密的《光学》也用来自眼睛的光线描述折射等复杂现象。

今天我们可以用多种方式反驳发射说（挑战：30 秒内说出三种反驳方法！），但这是后见之明。当时该理论对人而言合理；尽管欧几里得有所怀疑，发射说作为视觉解释被接受了至少一千年。令我吃惊的是，今天约一半活着的人仍相信发射说 [6]。

发射说对西方文化的影响仍见于语言与娱乐：美式英语常说某人"眼睛亮了"来形容强烈喜悦，仿佛激情点燃了内心之火；《超人》漫画主角拥有"热视线"超能力，瞪一眼就能让物体灼热，画面中红色光束从眼中射出；这些都归功于从眼中射出、携带内心超火之热的射线。

既然有太阳是主要光源的全部证据以及发射说的缺陷，为何它主导西方思想如此之久？原因之一是在启蒙运动与科学方法发展前，诉诸权威是解决几乎任何争论的可接受方式。例如约公元前 350 年亚里士多德说："在人类、绵羊、山羊与猪中，雄性牙齿比雌性多……"[1]。此后数世纪，亚里士多德的观点如此有影响，人们相信男人牙齿比女人多；尽管农民与医生不断查看人与动物的嘴，却没人想要数一数，或公布发现。若亚里士多德说男人牙齿更多，那就是更多。同样，恩培多克勒告诉人们光从眼睛射出，于是这成了定论。

发射说吸引人的一个特点是效率：我们脑中的火只照亮需要看的东西，别的不管；这似乎是对重要资源的合理使用——何必把宝贵的脑内火光浪费在没看的东西上？抛开其他不论，效率论据很好：火光珍贵，脑袋里能装的就那么多，尽量节省很合理。

这种效率正是 Turner Whitted 引入现代光线追踪的经典论文 [5] 的核心：它巧妙地把发射说所需的极少射线与现代光学描述的光传输结合起来。当我们生成眼睛射线（以及从待着色点发出的射线）时，我们在假装实践发射说，但随后用现代光学把光带回来完成着色步骤。

古代与现代光学方法的这种结合，把我们带到最新中的最新：本书中前沿的光线追踪算法。从约 2500 年前作为思想实验的卑微起源，到如今用拥有数十亿晶体管、每个仅几纳米宽的 GPU 模拟光线；优雅、强大、能生成既美丽又准确的图像，光线追踪再次崛起。旧者复新，且比以往更好。

借本书的工具，希望你让脑中之火装满好点子与积极情绪，并向环境发射光线，在"全局收集、局部着色"中创作美丽而有意义的作品。

#align(right)[——Andrew Glassner，Weta Digital 高级研究科学家，2021 年 1 月]

#v(0.4em)
#align(center)[◆ ◆ ◆]

本书出版时，距我们（NVIDIA）在 GDC 2018 推出 RTX 已逾三年。首批基于 Turing 架构的 RTX GPU 随后问世，首次在广泛可得的消费级 GPU 上实现硬件加速实时光线追踪。宣布 RTX 时，我们在价值 68,000 美元、配备四块 NVIDIA Volta GPU 的 DGX Station 上运行《星球大战："Reflections"》实时演示，因此技术遭遇相当程度的怀疑并不意外；更意外的是，几个月后下一代 GPU 架构发布时的猜测几乎不存在。显然世界尚未完全准备好迎接实时光线追踪，也少有人想到它这么快进入游戏。

与任何新技术一样，广泛采用前总有采用期。过去推出 GPU 硬件特性的经验表明，关键新特性约需五年才能广泛采用（再需几年下渗到移动设备 GPU）。但光追与消费 GPU 25 年历史上的许多特性不同，可能是自 15 年前可编程着色以来 GPU 最重要的技术进步。它首次让实时渲染开发者以全新、更自然的方式思考渲染算法，开启了此前限于离线渲染的算法选择世界；离线渲染约十年前已开始从光栅技巧与物理上看似合理的权宜之计转向基于物理的光线追踪渲染。我们相信这预示着实时渲染即将发生的一切——事实证明我们没错。

由于光追提供如此激进的新工具，它引发顶级渲染开发者中罕见的兴趣，使我们发布时能让多个引擎与十余款游戏展示光追画面。然而这对所有实时光追工作者仍是早期；尽管发布相对成功，仍难向普通人传达我们正身处其中的技术变革意义。

Turing 发布三年以来，人们越来越理解实时光线追踪的变革性：它不仅在游戏中实现更高质量图形，还改善许多日益依赖数字模型的行业的工作流……

#align(right)[——Ignacio Llamas]
]

#pagebreak()
#heading(level: 1, outlined: false, bookmarked: true)[撰稿人]
#block(width: 100%)[
#set par(first-line-indent: 0pt, justify: true, leading: 0.75em, spacing: 0.45em)
#set text(size: 9.2pt)
本书撰稿人来自 NVIDIA、Epic Games、Remedy Entertainment、Intel、Karlsruhe Institute of Technology、University of Utah、University of California Santa Barbara、Athens University of Economics and Business、Clausthal University of Technology 等机构，包括：Adam Marrs、Peter Shirley、Ingo Wald、Per Christensen、David Hart、Thomas Müller、Jacob Munkberg、Angelo Pesce、Josef Spjut、Michael Vance、Cem Yuksel、Alan Wolfe、Will Usher、Christiaan Gribble、Dmitry Zhdan、Tobias Zirr、Xueqing Yang、Yaobin Ouyang、Juha Sjöholm、Paula Jukarainen、Tatu Aalto、Patrick Kelly、Yuriy O'Donnell、Kenzo ter Elst、Juan Cañada、Evan Hart、Matt Pettineo、Felix Brüll、Robin Fynn Diedrichs、Thorsten Grosch、Andrew Kensler、David Murray、Alban Fichet、Romain Pacanowski、matt Pharr、Wessam Bahnassi、Zheng Zeng、Shiqiu Liu、Jinglei Yang、Lu Wang、Ling-Qi Yan、Nick Vitsas、Anastasios Gkaravelis、Andreas A. Vasilakis、Georgios Papaioannou、Pontus Andersson、Jim Nilsson、Tomas Akenine-Möller、Trevor David Black、Matt Pharr、Wenzel Jakob、Johannes Hanika、Carsten Benthin、Ingo Wald、Sven Woop、Attila Áfra、Joshua Barczak、Dmitry Bogoslovsky、Marco Salvi、Matthias Raab、Arne Schilling、Dirk Gerrit van Antwerpen、Oliver Klehm、Michael D. Adams、Alexander Christensen、Stefan Zellmann、Vinícius da Silva、Tiago Novello、Hélio Lopes、Luiz Velho、Jakub Boksansky、J. R. (Pete) Shirley、Michael Vance、Peter Shirley、Morgan McGuire、Tomas Akenine-Möller、Robert S. McNamara、Amitav Mohanty、Pradeep Srinivasan、Zhefeng Wang、Matthias Niessner、Daniel Thuerck、Suryakant Patidar、Angelo Pesce、Marc D. R. Rodrigues、Saam Qarni、Sushil Kumar、Brian Karis、Sebastien Lagarde、Lina Röschel、Daniel Thuerck、Rui Wang、Marco Tarini、Ling-Qi Yan、Miloš Hašan、Ravi Ramamoorthi、Pradeep Srinivasan、Rahul Sathe、Rui Wang、Nathan Reed、Chaitanya Patel、Amin Charania、Minghao Guo、Yaru Chen、Xiaoxue Zhang、Zhiqiang Wang、Zhongshi Qiu、Hao Zhou、Yue Qi、Libo Sun、Li-Yi Wei、Wenzel Jakob、Tzu-Mao Li、Milos Hašan、Ravi Ramamoorthi、Chris Wyman、Adam Marrs、Josef Spjut、David Hart、Cem Yuksel 等（部分名字按原文贡献者名单整理）。
]

#pagebreak()
#heading(level: 1, outlined: false, bookmarked: true)[记号]
#block(width: 100%)[
#set par(first-line-indent: 0pt, justify: true, leading: 0.75em, spacing: 0.5em)
本书数学记号：向量用粗体小写字母（如 $bold(v)$），矩阵用粗体大写字母（如 $bold(M)$）；标量为小写斜体字母（如 $a$、$v$）；点用大写字母（如 $P$）。归一化向量加帽（如 $hat(v)$）。向量分量写作 $v=(v_x,v_y,v_z)^T$，列向量转置为行向量以简化排版。矩阵分量为列向量 $m_i$，即 $M=[m_0,m_1,m_2]$。转置向量与矩阵记为 $v^T$、$M^T$。球面上的方向常用 $omega$ 表示，所有方向集合记为 $Omega$。向量叉积写作 $a times b$，点积写作 $a dot b$。

#table(columns: 2, [记号], [含义], [$P$], [点], [$v$], [标量], [$bold(v)$], [向量], [$hat(v)$], [归一化向量], [$bold(M)$], [矩阵])
]
