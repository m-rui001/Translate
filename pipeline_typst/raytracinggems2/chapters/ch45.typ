// 第 45 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(45, [面向科学光线追踪的快速体积梯度着色近似])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Carson Brownlee、David DeMarle　Intel Corporation
]
#heading(level: 2)[摘要]
在科学可视化中，直接体渲染的需求从用于交互式数据探索的快速近似，到面向公众的基于物理着色照片级渲染不等。梯度着色光照是科学体可视化中常用的非物理着色方法，相比简单前向光线步进提高了真实感并有助于区分数据中的特征。梯度着色相比简单光线投射需显著运行时开销，尤其当每个采样点都计算次级光线以产生阴影与环境光遮蔽等光照效果时。本章考察只在贡献最高的单个点着色的简单优化：实践中该方法可获得完整梯度着色的大部分特征识别与真实感收益，同时带来一个数量级的性能提升。

#heading(level: 2)[45.1　引言]
直接体渲染自 20 世纪 80 年代以来一直是三维标量场科学可视化的支柱 \[2\]。渲染算法与硬件加速的进步使离线过程可交互计算、进而实时计算，即使对大规模体数据亦然 \[4\]。直接体渲染对体渲染积分作分段线性近似，根据沿观察光线 x(λ) 在距离 λ 处的消光系数计算颜色衰减与不透明度：I = ∫\_0^D c(s(x(λ))) e^(–∫\_0^λ α(s(x(λ′))) dλ′) dλ。　(45.1)

颜色 c 由标量值 s 处的传递函数计算，c(s(x(λ)))；不透明度 α 同样由基于标量值的传递函数计算 α(s(x(λ)))。为显示每点处的表面光照，可修改 c 以利用基于点 x 处标量场梯度 ∇s(x) 的光照信息着色。图 45-1 右为简单视线光线步进的直接体渲染，左为同一图像加上着色、环境光遮蔽与阴影。积分的分段线性近似示意于图 45-2：图 45-1 的图像由光线投射（图 45-2a）与带次级光线的光线追踪（图 45-2b）积分产生。

#fig([图 45-1], [用简单体光线投射（右）与带阴影和环境光遮蔽（左）渲染的人头扫描。减少着色样本数使这一常用科学渲染方法可达到交互至实时帧率。], image("../figures/ch45_fig01.png", width: 11.98cm))
#fig([图 45-2], [(a) 用视线光线步进的直接体渲染。(b) 在眼线每个采样点计算阴影光线的光线投射。], image("../figures/ch45_fig02.png", width: 11.98cm))
对光线投射，这是每条视线 O(n) 计算（n 个体采样）；梯度着色需在每个点增加多次体查找以计算 ∇s(x)，而每点再加一条阴影光线或一个环境光遮蔽样本会使每条视线变为 O(n²)。我们把完整梯度着色方法称为 FG，把只用一个着色点的更快近似称为单次梯度着色 SSG。这些方法用于可视化工具包（VTK）\[7\]；VTK 是 ParaView \[8\]、VisIt \[1\] 等最常用开源可视化程序的骨干。VTK 有两种主要光线追踪渲染选项：Intel OSPRay \[9\] 与 NVIDIA OptiX \[6\]，其所有体渲染器都支持梯度着色。ParaView 自 5.2 起通过 OSPRay 1.x 支持内置体光线追踪，直至 5.8 都支持 SSG 着色。注意 ParaView 5.9 引入 OSPRay 2.x 重要特性（含路径追踪体渲染）后，暂时失去 SSG 渲染——因 SciVis 渲染器多项功能回退，它不在 OSPRay 2 初始特性中；该特性正被重新引入 OSPRay 2.6，并应重现于 ParaView 5.10。此处所有结果与图像使用 ParaView 5.9 与 OSPRay 2.6 预发布版。

每条观察射线 O(n) 计算(n 个体积样本);梯度着色增加多次额外……

#heading(level: 2)[45.2　方法]
所用方法形式与实现都很简单：计算按 alpha 贡献加权的所有梯度平均，然后从最高贡献点 Pmax 用平均梯度计算着色与次级光线。也可使用最高贡献的梯度，但取平均可最小化所得梯度随视角的变化。完整梯度着色与使用单着色点（由变量 #h(0pt, weak: true);useSingleShadeHeuristic#h(0pt, weak: true); 决定）的伪代码如下：

```
    void TraceVolumeRay()
    {
     float4 finalColor = {0,0,0,0};
     while(!steppingDone) {
       // Compute color and opacity at current sample point.
       sample = Volume_getValue(distance);
       color = mapThroughLookupTable(sample);
       alpha = (1.f - finalAlpha) *
        (1.f - exp(-color.a * dt * densityScale));

       // Compute gradient shading lighting.
       float4 ns = Volume_getGradient(distance);
       if (useSingleShadeHeuristic) {
```
```
       // Remember point of highest density for deferred shading.
       if (highestContribution < alpha) {
        highestContribution = alpha;
        highestContributionDistance = distance;
       }
       // Accumulate alpha and gradient.
       finalAlpha += alpha;
       gradient += ns * alpha;
     } else {
       // At every point, cast rays for contributions to integrate.
       shading = computeShading(distance, ns);
       color = lerp(gradientShadingScale , color, shading);
     }
     finalColor.blend(color, alpha);
     steppingDone = increase(&distance);
    }

    if (useSingleShadeHeuristic) {
     // At a single, point cast rays for contribution.
     float3 ns = normalize(gradient);
     shading = computeShading(highestContribtionDistance , ns);
     singleShading = shading * finalAlpha;
     finalColor = lerp(gradientShadingScale , finalColor , singleShading);
    }
  }
```
减少所需样本数的替代方法包括使用等值面（网格或隐式），或采用 delta tracking 在多趟中渐进计算等方法。位于传递函数峰值处的等值面可最小化着色操作，但对应一组等值面的传递函数由不透明度上的一组脉冲构成；用户定义传递函数偏离该形式越多，结果与基础梯度着色图像差异越大。关于 delta tracking，OSPRay 路径追踪算法使用 Woodcock 式 delta tracking \[5\]，相比固定步长光线步进可减少体采样偏置，ParaView 基于 OSPRay 的路径追踪也采用相同实现。45.3.2 节的图像与性能数据展示了我们解决的核心问题：要得到无噪声图像仍需要太多趟；降噪可减少所需样本，但引入自身开销，且在低样本数下会造成不可接受的特征模糊。

#heading(level: 2)[45.3　结果]
所有运行在双路 Intel Xeon Gold 5220（共 36 核）、256 GB RAM 与 GeForce RTX 2060 上执行。由于 OSPRay 目前仅 CPU，GPU 在这些结果中只用于显示。使用未修改的 ParaView 5.9.0 与支持单点着色的 OSPRay 2.6 预发布版。数据集为 3D Slicer \[3\] 项目的人头肿瘤扫描示例与 Disney 云 \[10\]，见图 45-3，颜色与不透明度传递函数显示在各自渲染图下方，不透明度对应控制点在传递函数范围上的高度。以下比较关联三种渲染方法：；完整梯度（FG）：每个眼线采样点都计算梯度与次级光线的梯度着色。；单次梯度（SSG）：沿光线只用单一采样点进行梯度着色计算。；路径追踪（PT）：使用 Woodcock 式 delta tracking 的路径追踪，作为另一种基于体梯度的基于物理着色方法，在科学可视化中日益常用，如今已是工作室渲染的标准。

#fig([图 45-3], [脑（左）与云（右）数据集及各自的传递函数。], image("../figures/ch45_fig03.png", width: 11.98cm))

#heading(level: 3)[45.3.1　图像质量比较]
45.3.1　图像质量对比：图 45-4 与 45-5 给出云与脑数据集的路径追踪图像。每像素单样本（spp）的第一幅图噪声很大；4 spp 时启用降噪器减少噪声，但图像非常模糊；约 32 spp 之前，模糊掉的数据特征对科学可视化应用可能不可接受。PT 在 32 spp 时比 FG 的 32 个环境光遮蔽（AO）样本更快，因为 FG 的 AO 光线样本数更多，而 PT 用 delta tracking 随机采样次级光线。图 45-6、45-7 分别给出 FG 与 SSG 着色的云数据集渲染；由于着色颜色未在多个样本上平均，SSG 在阴影与高光中呈现更高对比度。

#fig([图 45-4], [云路径追踪。从左到右：1 spp、4 spp（降噪）、32 spp（降噪）。], image("../figures/ch45_fig04.png", width: 11.98cm))
#fig([图 45-5], [脑路径追踪。从左到右：1 spp、4 spp（降噪）、32 spp（降噪）。], image("../figures/ch45_fig05.png", width: 11.98cm))
#fig([图 45-6], [用 FG 梯度着色的云光线追踪。从左到右：光线投射、阴影、阴影加 AO。], image("../figures/ch45_fig06.png", width: 11.98cm))
#fig([图 45-7], [用 SSG 的云光线追踪。从左到右：光线投射、阴影、阴影加 AO。SSG 产生更亮的高光与更暗的阴影。], image("../figures/ch45_fig07.png", width: 11.98cm))

#fig([图 45-8], [用梯度着色与 FG 光追的大脑:从左到右为光线投射、阴影……], image("../figures/ch45_fig08.png", width: 11.98cm))
#fig([图 45-9], [用 SSG 光追的大脑:从左到右为光线投射、阴影、阴影与环境光遮蔽。], image("../figures/ch45_fig09.png", width: 11.98cm))
加入阴影与环境光遮蔽光线后这一点更明显，此时最高贡献点往往位于体内部更深处。科学可视化语境中并不苛求与 FG 逐像素一致，首要目标是更好识别曲率与邻近区域，况且 FG 本身也不是基于物理的算法。SSG 的缺点是着色点依赖视角——最高贡献点随视角变化；但实践中没有用户报告二者有差异，并对 ParaView 引入的阴影与环境光遮蔽保真度表示满意。图 45-8、45-9 给出脑数据集的同样对比，最显著差异出现在加入环境光遮蔽时：SSG 显著增强颅骨表面内部的遮蔽，强化骨骼表面。

#heading(level: 3)[45.3.2　性能比较]
45.3.2　性能对比：表 45-1 给出 ParaView 中 1080p 分辨率下各种方法记录的性能数据。从一条阴影光线到一条阴影加 32 个环境光遮蔽样本，单点着色的性能提升约 5× 到 50×。尽管方法差异巨大，单点着色方法仍显著快于每像素单样本的 delta tracking；1 spp 方法不用降噪器，而 4 spp 与 32 spp 使用降噪器。当前使用中，我们认为路径追踪图像在至少 32 spp 前不够清晰，更低样本数使数据特征难以辨认。

#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 45-1　脑与云模型用 FG、SSG 与 PT 的性能数据。光线投射只计算直接光照；阴影增加一条阴影光线；阴影与 1 AO 加一条阴影与一条环境光遮蔽光线；阴影与 32 AO 加一条阴影与 32 条 AO……]
光线追踪（秒）　模型　光线投射　阴影　阴影与 1 AO　阴影与 32 AO　脑 FG 0.102 0.486 1.25 24.3　脑 SSG 0.091 0.097 0.142 0.454　云 FG 0.329 1.07 3.62 73.9　云 SSG 0.180 0.207 0.265 1.95　路径追踪（秒）　模型　1 spp　4 spp（降噪）　32 spp（降噪）　云 PT 0.643 2.44 19.0　脑 PT 0.401 1.49 11.7

#note([射线与 32 条环境光遮蔽射线。])

#heading(level: 2)[45.4　结论]
45.4　结论

#heading(level: 2)[参考文献]
#refentry("[1]", [Childs, H. et al. VisIt: An end-user tool for visualizing and analyzing very large data. https:\/\/escholarship.org\/uc\/item\/69r5m58v, 2012.])
#refentry("[2]", [Engel, K., Kraus, M., and Ertl, T. High-quality pre-integrated volume rendering using hardware-accelerated pixel shading. In Proceedings of the ACM SIGGRAPH\/EUROGRAPHICS Workshop on Graphics Hardware, pages 9–16, 2001. DOI: 10.1145\/383507.383515.])
#refentry("[3]", [Fedorov, A., Beichel, R., Kalpathy-Cramer, J., Finet, J., Fillion-Robin, J.-C., Pujol, S., Bauer, C., Jennings, D., Fennessy, F., Sonka, M., Buatti, J., Aylward, S., Miller, J. V., Pieper, S., and Kikinis, R. 3D slicer as an image computing platform for the Quantitative Imaging Network. Magnetic Resonance Imaging, 30(9):1323–1341, 2012. DOI: 10.1016\/j.mri.2012.05.001.])
#refentry("[4]", [Meißner, M., Hoffmann, U., and Straßer, W. Enabling classification and shading for 3D texture mapping based volume rendering using OpenGL and extensions. In Proceedings of the Conference on Visualization ’99: Celebrating Ten Years, pages 207–214, 1999.])
#refentry("[5]", [Morgan, L. and Kotlyar, D. Weighted-delta-tracking for Monte Carlo particle transport. Annals of Nuclear Energy, 85:1184–1188, 2015. DOI: 10.1016\/j.anucene.2015.07.038.])
#refentry("[6]", [NVIDIA. NVIDIA OptiX ray tracing engine. https:\/\/developer.nvidia.com\/optix, 2021. Accessed February 8, 2021.])
#refentry("[7]", [Schroeder, W. J., Martin, K. M., and Lorensen, W. E. The design and implementation of an object-oriented toolkit for 3D graphics and visualization. In Proceedings of Seventh Annual IEEE Visualization ’96, pages 93–100, 1996. DOI: 10.1109\/VISUAL.1996.567752.])
#refentry("[8]", [Squillacote, A. H., Ahrens, J., Law, C., Geveci, B., Moreland, K., and King, B. The ParaView Guide. Kitware, 2007.])
#refentry("[9]", [Wald, I., Johnson, G., Amstutz, J., Brownlee, C., Knoll, A., Jeffers, J., Günther, J., and Navratil, P. OSPRay—A CPU ray tracing framework for scientific visualization. IEEE Transactions on Visualization and Computer Graphics, 23(1):931–940, 2017. DOI: 10.1109\/TVCG.2016.2599041.])
#refentry("[10]", [Walt Disney Animation Studios. Data sets: Clouds. https:\/\/www.disneyanimation.com\/data-sets\/?drawer=\/resources\/clouds\/, 2020. Accessed February 8, 2021.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
第 7 部分　在野外的光线追踪

#heading(level: 2)[第 7 部分　在野外的光线追踪]
借助现代 GPU，光线追踪效果现在可在实时图形管线中实现，从而带来更高视觉质量的机会：光线追踪能更容易地捕捉真实光照，包括反射、折射、阴影与全局光照。然而天下没有免费的午餐：游戏引擎多年来一直是针对基于光栅化的图形管线优化的，集成的光线追踪需要审慎的设计考量。此外，高质量光线追踪图像在高分辨率下每像素使用数千条光线，这在实时中还不可行；这意味着有限光线预算的光线追踪必须与降噪技术结合，才能同时满足性能与质量目标。尽管有这些挑战，光线追踪在游戏中的应用已取得巨大进展，如今已出现在一些最流行的游戏作品中，为交互应用的视觉保真度树立了新标杆。本部分展示这一目标是如何实现的。Control 是最早使用光线追踪的游戏之一，第 46 章《Control 中的光线追踪》介绍该游戏对反射、接触阴影、间接漫反射光照及相应降噪器的实现，实时生成的视觉结果令人惊艳。经光线追踪增强的 Quake 2（Quake 2 RTX 项目，Q2VKPT）是把路径追踪应用于经典游戏的良好展示，第 47 章《在 Quake 2 中使用子集重要性采样的光源采样》探讨一个非常活跃的研究主题：如何高效地对含大量光源的场景进行光线追踪——将每像素随机选择光源子集与子集内多重重要性采样结合。写作时，Fortnite 是世界上最流行的游戏，第 48 章《Fortnite 中的光线追踪》介绍 Fortnite 第 15 赛季中集成光线追踪技术（含阴影、反射与全局光照）的方法：通过把精心调校的光线追踪效果与现代降噪技术及 NVIDIA 深度学习超采样（DLSS）结合，团队在满足严格性能目标的同时大幅提升视觉质量。

第 49 章《ReBLUR：分层循环降噪器》介绍一种为实时光线追踪应用设计的新颖降噪器，已部署于 Cyberpunk 2077、Watch Dogs: Legion 等近期作品；它通过空间与时间上积极复用信息，仅用每像素少数样本即可产生实用结果。第 50 章《Unreal Engine 4 中光线追踪内容兼容性的实用方案》讨论在应用还须支持旧硬件时使用光线追踪的挑战与解决方案，涵盖混合半透明与动态植被两种已成功用于发行游戏的技术。这些章节展示了近期游戏作品中光线追踪成功应用的多个实例；除了出色的视觉结果，还细致讨论了使其成为可能的挑战与技术。希望这些章节能为未来的光线追踪交互应用带来启发。

Jacob Munkberg

