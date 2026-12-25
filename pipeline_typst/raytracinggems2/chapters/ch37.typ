// 第 37 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(37, [小体素场景的光线追踪])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Dylan Lacewell　NVIDIA
]
Dylan Lacewell　NVIDIA

#heading(level: 2)[摘要]
我们用 NVIDIA OptiX 为体素\/砖块场景构建加速结构，并以带描边与一次反弹间接光照的非真实感风格渲染；该方法在近期 RTX 硬件上以交互帧率运行，完全在 OptiX 着色器中实现，无后处理。

#heading(level: 2)[37.1　引言]
37.1　引言


#heading(level: 2)[37.2　资产]
37.2　资产

#heading(level: 2)[37.3　几何与加速结构]
37.3　几何体与加速结构

#fig([图 37-2], [我们保留输入模型中的所有砖块，从而支持裁剪平面。], image("../figures/ch37_fig02.png", width: 11.98cm))
#fig([图 37-3], [为 VOX 模型构建场景的不同方式。左：扁平三角网格。中：砖块作为自定义图元。右：实例化三角形砖块。], image("../figures/ch37_fig03.png", width: 11.98cm))
#heading(level: 3)[37.3.1　扁平三角网格]
37.3.1　扁平三角网格：传统做法是把每块三角化并把所有三角形拼成单一网格，再在其上构建几何加速结构（GAS）。这充分利用光线追踪硬件进行加速遍历与光线\/三角形求交；但砖块是体积化的，单位体积表面积大，每块用 12 个三角形表示会占用大量设备内存，对带倒角或凸点的建模砖块更甚。

静态网格可更激进地优化，至少对简单六面砖块，例如合并相邻砖块的共面面 \[1\]；但这些改动是破坏性的，会排除后续编辑砖块或改变透明度的可能。我们的实现尽可能在砖块间共享顶点，但除此之外不优化网格。

#heading(level: 3)[37.3.2　自定义求交程序]
37.3.2　自定义求交程序：砖块也可在 OptiX 中表示为带自身求交与包围程序的自定义图元。这把光线\/砖块求交移到软件中（光线仍由硬件遍历加速结构）。为此我们用 CUDA\/OptiX 实现了 Majercik 等人 \[7\] 的快速光线\/砖块求交算法，并作简化假设：每块轴对齐且物体空间尺寸为 1，光线假定从砖块外开始（因偏置而从砖块内略微开始的光线会错过砖块）。好处是自定义图元内存占用远小于扁平网格：求交程序只需访问 4 字节 (xi, yi, zi, ci) 体素索引数组、调色板以及世界空间模型尺寸。体素还可分组为小块（如 8 × 8 × 8 体素作为一个自定义图元），用网格数字微分分析（DDA）算法 \[9, 4\] 在软件中遍历。块比单砖块内存更少（索引更少、RTX 加速结构叶节点更少），但代价是叶级未充分利用 RTX 硬件。

#heading(level: 3)[37.3.3　实例化三角形砖块]
37.3.3　实例化三角形砖块：第三种方式是把单块表示为小 GAS 中的三角形，并用实例加速结构（IAS）在模型上实例化，而非扁平网格。OptiX 暴露逐实例可见性掩码（非逐图元），我们发现它有助于后文某些着色效果。每个仿射变换 12 个浮点的内存成本介于扁平网格与自定义图元之间。实例化是支持更重量级砖块（如图 37-4 的带倒角砖块）的高效方式。

#fig([图 37-4], [带倒角砖块：实例化便宜，三角化昂贵。图中每块有 44 个三角形。], image("../figures/ch37_fig04.png", width: 11.98cm))
#heading(level: 2)[37.4　着色]
37.4　着色

#fig([图 37-5], [构造描边。左上：原始砖块。右上：缩放并反向的外壳几何（为可视化而着色）。左下：深度偏置为 0 的描边。右下：深度偏置为五块砖的描边。], image("../figures/ch37_fig05.png", width: 11.98cm))
作为实验，我们把该多趟光栅化方法改造到光线追踪如下（另见图 37-5）：1. 构建第二个包含外壳几何的加速结构，每块绕中心略微放大（所有图中缩放 1.2）。实践中不必是独立加速结构，只要遍历时可与原几何区分。

2. 在每个子像素样本处，向常规场景投射主相机光线找到最近命中，并在逐光线数据中返回其距离。3. 主光线之后，立即用相同原点与方向射出一条特殊阴影光线，但针对外壳加速结构追踪，并以主光线距离作为 t-max（本质上是个微型深度缓冲）。把 OptiX 光线标志设为剔除正面；若击中外壳几何则返回可见性 V = 0，否则 V = 1。4. 独立地完成主光线路径，追踪弹射与阴影光线并返回辐射亮度 R。5. 返回 V × R 作为最终路径辐射亮度——描边处为黑色。很容易想在步骤 4 完成弹射前检查 V，但会引入依赖，且对简单 Lambert 着色略慢（对更昂贵着色也许仍值得）。外壳几何额外内存取决于原场景如何表示图元：对扁平三角网格，很难避免内存中保存完整场景的第二份拷贝（不能简单插入一个缩放实例，因为每块须局部缩放）。对每图元一块的自定义图元，若略微缩放用户定义盒（本质是位移界），可在同一加速结构中表示外壳而不增加内存：为每种光线类型分配不同求交程序——辐射光线求交单位盒，阴影外壳光线求交缩放盒且无需算法线。若自定义图元网格含多块，因缩放须把砖块插入邻单元、使 DDA 遍历复杂化，较难实现（我们未实现）。对实例化砖块，需为局部缩放砖块保存每变换的第二份拷贝；我们把原变换与新变换都存于同一加速结构，用 OptiX 可见性标志让辐射光线看不到外壳、反之亦然——约双倍内存，并不便宜。遍历还有几点：与原始光栅化算法一样，外壳阴影光线的深度偏置参数可控制描边出现在每块周围还是更大尺度。此外我们避开了原算法常见的锐边问题，因为绕质心缩放砖块而非沿法线膨胀顶点。作为物体空间方法，描边在屏幕空间未必均匀，取决于视场——这也许可取也许不可取；不过砖块模型通常出于美学用较小视场相机渲染。

#fig([图 37-6], [合并用于性能测试的多个场景(494 万砖块)。], image("../figures/ch37_fig06.png", width: 11.98cm))

#heading(level: 2)[37.5　性能测试]
37.5　性能测试

#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 37-1　场景内存（几何与加速结构）与平均内核时间（对 4800 次启动，两个场景，1200 × 800 图像，NVIDIA RTX 3060 Ti）。]
#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 37-2　表 37-1 两场景每次启动的光线数。]
设备内存（MB）　内核时间（ms）　小场景　无描边　有描边　三角网格 50.19 -- 1.48 --　Custom-1 3.37 3.37 1.54 2.53　Custom-8 0.22 -- 2.90 --　实例化砖块 25.64 51.21 1.38 1.84　合并场景　三角网格 3903.56 -- 2.75 --　Custom-1 261.71 261.71 2.45 3.63　Custom-8 12.76 -- 4.29 --　实例化砖块 1244.31 2443.67 2.34 3.15

#align(center, image("../figures/ch37_eq07.svg", width: 11.15cm))
分开启动比每次启动每像素两、四样本更快;结果……


#heading(level: 2)[37.6　讨论]
37.6　讨论

#heading(level: 2)[致谢]
致谢：感谢 Keith Morley 与 David Hart 关于光线追踪砖块的多次讨论，感谢 Mike Judge 提供艺术作品！

#heading(level: 2)[参考文献]
#refentry("[1]", [Barrett, S. stb. https:\/\/github.com\/nothings\/stb\/blob\/master\/stb\_voxel\_render.h, 2021. Accessed February 2021.])
#refentry("[2]", [Choudhury, A. N. M. I. and Parker, S. G. Ray tracing NPR-style feature lines. In NPAR ’09: Proceedings of the 7th International Symposium on Non-photorealistic Animation and Rendering, pages 5–14, 2009.])
#refentry("[3]", [ephtracy. MagicaVoxel. https:\/\/ephtracy.github.io\/, 2021. Accessed February 2021.])
#refentry("[4]", [gltracy. MagicaVoxel. Shadertoy, https:\/\/www.shadertoy.com\/view\/MdBGRm, 2013. Accessed April 2021.])
#refentry("[5]", [jpaver. Open game tools. https:\/\/github.com\/jpaver\/opengametools, 2021. Accessed February 26, 2021.])
#refentry("[6]", [Judge, M. Mini Mike’s Metro Minis. https:\/\/github.com\/mikelovesrobots\/mmmm, 2021. Accessed February 2021.])
#refentry("[7]", [Majercik, A., Crassin, C., Shirley, P., and McGuire, M. A ray-box intersection algorithm and efficient dynamic voxel rendering. Journal of Computer Graphics Techniques, 7(3):66–81, 2018. http:\/\/jcgt.org\/published\/0007\/03\/04\/.])
#refentry("[8]", [Ogaki, S. and Georgiev, I. Production ray tracing of feature lines. In SIGGRAPH Asia 2018 Technical Briefs, 15:1–15:4, 2018. DOI: 10.1145\/3283254.3283273.])
#refentry("[9]", [Pharr, M., Jakob, W., and Humphreys, G. Physically Based Rendering: From Theory to Implementation. Morgan Kaufmann, 3rd edition, 2016.])
#refentry("[10]", [Wald, I. OWL: A node graph “wrapper” library for OptiX 7. https:\/\/github.com\/owl-project\/owl, 2021. Accessed March 2021.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
第 6 部分　性能

#heading(level: 2)[第 6 部分　性能]
尽管电影业可能希望 60 秒渲染一帧，但在电子游戏与其他交互应用中，我们希望一秒渲染 60 帧或更多，每幅图像只有寥寥数毫秒。本部分章节聚焦探索光线追踪性能优化空间的各种主题，提出算法与启发式改进，助力对更快运行速度与更小内存占用的不懈追求。第 38 章《DXR 中的 CPU 性能》讨论若干提高基于 DirectX Raytracing 应用性能以应对内存与计算需求的实用方法，包括关注状态对象集合、增量编译、审慎的着色器表结构，以及摊销加速结构重建。第 39 章《使用光线追踪硬件进行逆变换采样》介绍如何用光线追踪硬件执行逆变换采样，把图像纹理映射到几何体以进行硬件加速光线测试，并以环境贴图等发射纹理作为动机示例。第 40 章《使用 RTX 可见性掩码加速布尔可见性操作》详述如何改进渲染裁剪几何体以检查精细场景的性能：作者展示如何把昂贵的 any-hit 着色器求值转化为高效的硬件加速可见性掩码，表示布尔值可见性函数的析取。第 41 章《实用空间哈希映射更新》扩展先前的空间哈希技术，并推广该机制以支持任意数据类型的更新，通过使用新颖的变更列表并在之后解析与提交来实现，还讨论了环境光遮蔽与环境光照中的实际应用。第 42 章《GPU 上用于预测渲染的高效光谱渲染》论证光谱渲染相对传统三基色渲染的价值，并在该假设下探索优化中间缓冲、波长选择与光谱资产管理的方法；虽然实时完全收敛结果留待未来工作，作者展示降噪低样本结果可达约每秒 30 幅图像。第 43 章《GPU 上高效无偏体积路径追踪》提出若干优化以提高体积路径追踪性能，不仅改善运行时性能，还把内存消耗降低 6.5 倍；使用多级数字微分分析器与间接纹理把执行时间改善两到三倍。第 44 章《路径追踪 RBF 粒子体积》讨论把径向基函数（RBF）模型用于体渲染，使用 OSPRay 与 Open Volume Kernel Library 展示示例实现，并包含开源实现伪代码；作者在 28 核 Intel Xeon 处理器上评估 5100 万粒子体积的性能。第 45 章《面向科学光线追踪的快速体梯度着色近似》详述一种体渲染优化：仅在可见光线上单个点求值光照，这一简单技巧把 ParaView 渲染性能提升 5–50 倍。希望本部分能为通过光线追踪实现前所未有的性能水平提供有价值的洞见。


Josef Spjut、Michael Vance

