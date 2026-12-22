// 第 38 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(38, [DXR 中的 CPU 性能])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Peter Morley　NVIDIA
]
#heading(level: 2)[摘要]
DirectX Raytracing（DXR）性能指南主要关注在图形处理器（GPU）上加速光线追踪。本章关注避免 DXR 在中央处理器（CPU）侧造成的停顿与瓶颈。

#heading(level: 2)[38.1　引言]
多数游戏引擎必须在玩家穿行于构建环境时把资产换入换出内存。通常游戏世界空间被划分为离散瓦块或体积，只有靠近玩家的元素驻留内存，较远项目可选地用占位符或降低细节层次（LOD）几何体代替。在渲染器中实现 DXR 光线追踪会增加若干显著的内存与计算开销。本章介绍优化加速结构与着色器表管理的技术，减少 DXR CPU 开销的方法包括：；使用通用命中组着色器，并为状态对象使用预编译集合。；使用增量式状态对象编译。；降低局部根签名的着色器表复杂度。；限制加速结构（AS）的构建与重拟合。

#heading(level: 2)[38.2　光线追踪管线状态对象]
38.2　光线追踪管线状态对象

#fig([图 38-1], [九个命中组着色器可合并为单一通用表面命中组……], image("../figures/ch38_fig01.png", width: 11.98cm))
图 38-1　通过统一常见材质的着色方式，九个命中组着色器可整合为单个通用表面命中组。引擎会把命中组分为透明、贴花、通用、次表面材质等类别。

#heading(level: 3)[38.2.1　增量式状态对象修改]
光追 PSO 编译因驱动编译可能计算昂贵……

#fig([图 38-2], [预编译 DXIL 二进制在启动时编译进状态对象集合，最终再编译成光线追踪管线状态对象。], image("../figures/ch38_fig02.png", width: 11.98cm))
#heading(level: 3)[38.2.2　状态对象集合]
减少光追 PSO 编译时间的另一有用策略……

#heading(level: 2)[38.3　着色器表]
生成复杂着色器表在 CPU 上常是昂贵过程。着色器表包含交换记录数组，定义顶层加速结构（TLAS）中每个顶层实例局部根签名的资源绑定。

#heading(level: 3)[38.3.1　在 GPU 上构建局部根签名]
按 DXR 功能规范 \[3\]，局部根签名（LRS）最多可用 4 KB 内存存放描述符与其他资源数据。LRS 的一个特殊优势是其底层内存可分配在 GPU 内存中，以在遍历着色时获得低延迟。

若 LRS 使用常量缓冲或根常量缓冲，在 CPU 侧为大量着色器记录不断更新这些内存资源可能非常昂贵。可用计算着色器读取含场景资源信息的 CPU 系统内存缓冲，写出着色器表资源数据。在 GPU 上构建着色器表并使用仅 GPU 可见内存的另一优势是：访问常量缓冲与其他资源描述符时避免 PCIe 读流量（GPU 到 CPU 内存）。；LRS 优点：根签名内存大小 4 KB；更新着色器记录有 CPU 开销。；LRS 缺点：根签名内存可配置。

#heading(level: 3)[38.3.2　全局根签名]
全局根签名（GRS）的一个局限是：若状态对象着色所需资源超过 GRS 内存容量，资源管理需特别注意。另一局限是 GRS 限于 64 个 DWORD（256 B）且只能绑定一个。更多局限见 White 与 Satran \[6\]。例如若需根常量管理资源索引，可把根常量累积到单个结构化缓冲并用着色器资源视图（SRV）访问。；GRS 优点：统一根签名管理；不用 LRS 时无需着色器表管理。；GRS 缺点：根签名内存大小 256 B；根签名内存须位于系统内存；需要替代方式管理大根数据集。

38.3.3　GRS 与 LRS 对比

#heading(level: 3)[38.3.4　与光栅化器共享资源]
若着色器表构建无法在 GPU 上执行，则须用技术减少管理资源视图（常量缓冲视图、着色器资源视图或无序访问视图）的 CPU 开销。这可能涉及从已建立的光栅化引擎资源中提取光线追踪所需资源。LRS 的资源视图管理通常大量使用 CopyDescriptors 或 #h(0pt, weak: true);CopyDescriptorsSimple#h(0pt, weak: true);，从存于单个大描述符堆中的视图仓库复制；混合（光栅化加光线追踪）渲染器通常需要这些复制。当光栅化器消费新顶点与索引缓冲时也适用同样的资源共享：这些缓冲须传给 AS 构建器以在光线遍历中包含它。

#heading(level: 3)[38.3.5　无绑定资源数组]
若可能，首选方案是彻底避免构建着色器表，改为动态索引无绑定资源。无绑定资源用含资源视图数组的描述符表实现：大描述符表存于 GRS，可按被求交图元的实例与几何索引访问（另见第 17 章）。

#heading(level: 2)[38.4　加速结构]
#heading(level: 3)[38.4.1　概述]
把数百万三角形处理进光线追踪 AS 在 GPU 与 CPU 上代价都可能高得难以承受。第一个挑战是管理进入和离开玩家渲染体积的瞬态几何体：每帧需为进入体积的新几何构建新底层加速结构（BLAS），反之不再可见的现有加速结构需释放……

#fig([图 38-3], [包含大量小行星的集合，每个存于独立 BLAS。视锥剔除技术用于减少 BLAS 内存占用与 TLAS 大小。], image("../figures/ch38_fig03.png", width: 11.98cm))
若 AS 用于反射或阴影，则需玩家一定半径内的所有几何体，而不只是视锥中的。几何体进出 AS 会导致多次访问操作系统内存管理器，这些内存请求会引入 CPU 开销。图 38-3 展示小行星场：不在纳入半径内的顶层小行星实例从 AS 中剔除；TLAS 实例化每个可见小行星 BLAS，纳入半径外的小行星不进入 TLAS 且其 BLAS 可释放。避免 CPU 侧内存分配停顿的一种工具是子分配 AS 缓冲内存：不常向操作系统（OS）请求大内存池可降低 CPU 开销，因为常见情况是从已有内存块子分配。压缩（compaction）也有助于减少 AS 所需内存：削减初始构建所需的保守内存分配。使用压缩的 AS 显著降低内存占用，进而减少 CPU 开销——AS 内存更少意味着从 OS 获取子分配器内存块的请求更少。

#heading(level: 3)[38.4.2　与光栅化器共享资源]
若缓冲为可接受构建格式之一，构建 AS 的顶点与索引缓冲有望复用光栅化资源。多数引擎压缩其顶点缓冲，准备构建 AS 时被迫解压并复制资源。RT Core 只能解释 16 位或 32 位精度顶点形式的三角形，更多信息见 Ampere 白皮书 \[4\]。若引擎必须复制顶点缓冲来构建 AS，注意构建后建议释放这些复制资源以降低内存消耗。

#heading(level: 3)[38.4.3　可形变、动画与静态 AS 构建]
AS 中几何类型主要分三类：静态、动画与可形变。静态几何可定义为整体统一变换的三角网格，如建筑、道路、标志；动画几何的网格中有成组三角形发生变换但保持原拓扑，如角色动画；可形变几何的所有三角形可任意变换而不保持原拓扑，如粒子效果。静态几何的主要优点只需一次完整构建；动画几何也需预先构建，但每个关键帧需快速构建更新，对 GPU 性能影响远小于完整构建——需网格蒙皮计算通道和每帧快速构建来更新形变三角形的 AS 包围盒。减少构建时间的一种方法是让 TLAS 中静态对象比例高于动态对象：静态对象只需一次性构建，动态对象可能每帧需更新或完整重建。动画与静态几何都可压缩，但需额外内存同时驻留原构建与压缩后构建。极端动画的静态拓扑（如奔跑动画）或拓扑彻底改变的对象（破碎物或粒子）需在每次可形变几何更新时完整构建，以保持最优遍历性能。随着三角形远离原构建位置，AS 遍历性能会退化，从而随时间损害性能。

权衡是每 N 帧对可形变几何做一次完整构建、期间做重拟合构建，可保持可接受的构建与遍历性能，但需针对每个引擎调整。限制每帧 AS 构建与更新次数也是保持 GPU\/CPU 性能稳定的好方法，代价是对象有时可能在应被追踪后的下一两帧才出现在 AS 中，表现为几何体弹出。RTX 最佳实践博客 \[5\] 详述了加速结构管理。

#heading(level: 3)[38.4.4　改进步长\/ LOD 性能]
若引擎采用 LOD 系统，AS 构建负载会因额外 LOD 构建及 TLAS 中 LOD 管理而增加。例如 LOD 系统含四个细节层次时，某些处于 LOD 过渡的资产可能需要分别构建并压缩四次。反之，若内存中只保留一个 LOD，可防止 LOD 过渡弹出（随机 LOD 博客 \[1\] 描述了另一个问题集）。博客中方法通过在加速结构中为每条光线随机屏蔽 TLAS 中某个 LOD，实现平滑 LOD 过渡，但代价是 AS 中需维护更多几何体。LOD 选择的一个预防事项是可能在光栅化与光线追踪间引入位置数据 bug：若加速结构每个模型只用一个 BLAS，LOD 不匹配会导致自阴影错误。光线追踪中缓解自阴影的一种技术是给光线原点加偏置。图 38-4 展示主光线与光栅化 LOD 不匹配时的自阴影 bug。对光线追踪避免 LOD 系统不仅减少 BLAS 内存，还减少 AS 构建次数；代价是远处高度细分的几何体可能损害遍历性能，但 TLAS 设计用于防止这些高度细分区域浪费遍历时间，故性能权衡可能没想象中差。

#fig([图 38-4], [因 LOD 不匹配，BLAS 与光栅化顶点缓冲数据不同，结果产生自阴影伪影 \[1, 图 3\]。], image("../figures/ch38_fig04.png", width: 11.98cm))
#heading(level: 2)[38.5　结论]
本章旨在帮助更好理解某些 DXR 设计选择的利弊及其对 CPU 性能的影响。总之，建议尽可能简化 RTPSO，并异步编译状态集合以供纳入 RTPSO；在 GPU 内存中分配着色器表并在 GPU 上构建，以降低 CPU 开销并改善遍历着色性能；限制每帧 AS 构建次数，以减少向 OS 的内存请求并减少 GPU 上的 AS 构建时间。为 DXR 实现 LOD 算法会引入大量额外内存与额外 AS 构建，但能成功防止光栅化器与光线追踪器之间的 LOD 不匹配。

#heading(level: 2)[参考文献]
#refentry("[1]", [Lloyd, B., Klehm, O., and Stich, M. Implementing stochastic levels of detail with Microsoft DirectX Raytracing. NVIDIA Developer Blog, https:\/\/developer.nvidia.com\/blog\/implementing-stochastic-lod-with-microsoft-dxr\/, June 15, 2020.])
#refentry("[2]", [Microsoft. ID3D12Device7::AddToStateObject method (d3d12.h). Windows Developer, https:\/\/docs.microsoft.com\/en-us\/windows\/win32\/api\/d3d12\/nf-d3d12-id3d12device7- addtostateobject, September 15, 2020.])
#refentry("[3]", [Microsoft. Local root signatures vs global root signatures. DirectX Raytracing (DXR) Functional Spec, https:\/\/microsoft.github.io\/DirectX-Specs\/d3d\/Raytracing.html\#local- root-signatures-vs-global-root-signatures, 2021.])
#refentry("[4]", [NVIDIA. Ampere GA102 GPU architecture: Second-generation RTX. White paper, https:\/\/www.nvidia.com\/content\/PDF\/nvidia-ampere-ga-102-gpu-architecture- whitepaper-v2.pdf, 2021.])
#refentry("[5]", [Sjoholm, J. Best practices: Using NVIDIA RTX ray tracing. NVIDIA Developer Blog, https:\/\/developer.nvidia.com\/blog\/best-practices-using-nvidia-rtx-ray-tracing\/, August 10, 2020.])
#refentry("[6]", [White, S. and Satran, M. Root signature limits. Windows Developer, https:\/\/docs.microsoft.com\/en-us\/windows\/win32\/direct3d12\/root-signature-limits, May 31, 2018.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
