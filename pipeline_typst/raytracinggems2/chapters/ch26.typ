// 第 26 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(26, [让光线追踪细节层次交叉淡化变得简单])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Holger Gruen　Intel Corporation
]
#heading(level: 2)[摘要]
当今游戏引擎中的光线追踪技术需与光栅化技术在混合渲染管线中共存。类似地，用于降低光栅化成本的细节层次（LOD）技术也必须被光线追踪效果匹配，以避免渲染伪影。本章重新审视组合光线追踪与光栅化可能产生的一些问题，并讨论更一般的光线追踪 LOD 过渡方法。

#heading(level: 2)[26.1　引言]
DirectX Raytracing（DXR）API \[7\] 引发了用高质量效果取代光栅化效果的新浪潮。截至本文写作时，完全光线追踪的 3A 游戏仍是例外；即便高端 GPU 也难以对某些 3A 游戏所需的大量动态几何体进行光线追踪。因此混合使用光线追踪与光栅化的混合渲染管线很常见。游戏引擎采用多种技术 \[6\] 降低场景元素的几何复杂度以减小渲染成本。为避免通过顶点动画连续几何简化及由此产生的边坍缩（即 geomorphing，见 \[3\]）的复杂性与局限，许多引擎改为在两个离散几何 LOD 之间进行交叉淡入\/交叉抖动（如 \[2\]），例如在 LOD0 与 LOD1 之间。这里 LOD0 表示顶点与三角形比 LOD1 更少的几何体。通常用区间 \[0.0, 1.0\] 内的过渡因子 f 控制交叉淡入 LOD 过渡（见图 26-1 的光线追踪过渡示例）。光栅化过渡时，引擎需同时绘制 LOD0 与 LOD1：绘制 LOD0 时像素着色器使用均匀伪随机数 r∈\[0.0,1.0\]，若 r \< f 则丢弃当前像素；绘制 LOD1 的像素着色器使用同一 r，若 r ；f 则丢弃。这意味着 r 需以像素二维位置为种子计算，或使用含随机数的屏幕空间对齐纹理。低差异伪随机序列（如 \[1\]）或存储此类序列的预计算纹理有助于让过渡不那么明显。交叉淡入 LOD 过渡也适合光线追踪：它避免对 geomorphing 几何体重拟合或重建 BVH，而可按需在顶层加速结构（TLAS）中实例化离散 LOD 的底层加速结构（BLAS）。因此与光栅化过渡时需渲染两个 LOD 类似，需在 BVH 中放入两个或更多 LOD 的几何体以启用光线追踪过渡（另见 \[5\]）。

#fig([图 26-1], [光追 LOD 交叉淡化的三个阶段:左为最高 LOD,中为一半……], image("../figures/ch26_fig01.svg", width: 11.98cm))
不过目前 DXR 并未提供让潜在遍历硬件处理高质量 LOD 过渡的显式直接 API 支持。DirectX 规范 \[7\] 提到遍历着色器（traversal shader，\[4\]）作为未来可能的特性，但何时实现尚不明确。在混合光线追踪技术中，光线原点通常由给定像素的世界空间位置导出，遍历着色器可用与前述像素着色器相同的逻辑实现基于 LOD 的交叉淡入：不丢弃像素，而是按每像素均匀随机数 r 把光线转发到所选 LOD 的 BLAS。NVIDIA 开发者博客 \[5\] 描述了一种利用 BLAS 实例的逐实例掩码与适当光线掩码实现由遍历硬件加速的 LOD 交叉抖动的技术：把过渡因子 f 映射到两个不同实例掩码，如 LOD0 用 mask0、LOD1 用 mask1。若 f = 1.0，则 LOD1 的实例掩码所有位为 1、LOD0 全部为 0；f = 0.6 表示 LOD1 的 mask1 前 uint(0.6\*8) 位为 1，LOD0 的 mask0 = \~mask1 & 0xFF。该方案确保每像素光线掩码只需随机设置八位中的一位。正如 Lloyd 等人 \[5\] 所述，使用 8 位掩码限制了随机 LOD 过渡的层数；且占用实例掩码会阻碍其用于其他用途。若有限的 LOD 过渡层数成为质量问题，或掩码位另有用处，可把过渡逻辑移到 any-hit 着色器阶段：any-hit 着色器可不受 \[5\] 限制地求值随机过渡，它可把 r 存入光线载荷，若 r \< f 且击中 LOD0 的 BLAS 中三角形则忽略命中；同样若 r ；f 则忽略 LOD1 的 BLAS 命中。但用 any-hit 着色器做 LOD 交叉淡入的性能影响远高于 \[5\] 的技术，因为它把忽略命中的决定推迟到需逐命中\/逐三角形运行的可编程着色器阶段；着色器调用会打断硬件遍历，性能影响可能很大。注意潜在的遍历着色器实现也需打断硬件遍历，但频率不是三角形命中而是低得多的遍历包围盒命中。总之，当物体多于两个 LOD 位于 BVH 中且程序员要在若干 LOD 间选择（例如仅根据距光线原点的距离）时，any-hit 或遍历着色器是唯一选择，因为实例掩码无法提供这种灵活性。

目前 DXR 未提供明显直接 API 支持让潜在遍历……

虽频率不是三角形命中,而是低得多的遍历包围盒命中……

#heading(level: 2)[26.2　问题陈述]
26.2　问题陈述

#fig([图 26-2], [含由几何光栅化像素的 G-buffer 3×3 区域。], image("../figures/ch26_fig02.svg", width: 11.98cm))
#fig([图 26-3], [含 LOD0 与 LOD1 像素的 G-buffer 3×3 区域及底层……], image("../figures/zh_ch26_fig03.svg", width: 11.98cm))
中心 G-buffer 像素(图 26-2)属于 LOD0,却可能命中 LOD1 几何。

#heading(level: 2)[26.3　解决方案]
26.3　解决方案

#fig([图 26-4], [选错 LOD(如 LOD1)会导致自阴影瑕疵。], image("../figures/ch26_fig04.svg", width: 11.98cm))
1. 光栅化时从 \[0,1\] 均匀伪随机选 r 决定……

光追 LOD 过渡;若担心质量,可能需改用任意命中着色器方案。

#heading(level: 2)[26.4　未来工作]
26.4　未来工作

#fig([图 26-5], [光追 LOD 交叉淡化的三个阶段:f=0.904(左)、0.75(中)……], image("../figures/ch26_fig05.png", width: 11.98cm))
射线值;进入实例的遍历只有比较操作满足才继续……

#heading(level: 2)[26.5　结论]
本章扩展现有方案,确保光栅化与光追间无 LOD 不匹配……

所描述方法可利用完全硬件加速遍历,若实例掩码质量……

#heading(level: 2)[参考文献]
#refentry("[1]", [Ahmed, A. G. M., Perrier, H., Coeurjolly, D., Ostromoukhov, V., Guo, J., Yan, D.-M., Huang, H., and Deussen, O. Low-discrepancy blue noise sampling. ACM Trans. Graph., 35(6), Nov. 2016. ISSN: 0730-0301. DOI: 10.1145\/2980179.2980218. https:\/\/doi.org\/10.1145\/2980179.2980218.])
#refentry("[2]", [Arlebrink, L. and Linde, F. A study on discrete level of detail in the Unity game engine. https:\/\/draketuroth.files.wordpress.com\/2018\/06\/a-study-on-discrete-level-of-detail- in-the-unity-game-engine.pdf, 2018.])
#refentry("[3]", [Hoppe, H. Progressive meshes. In Proceedings of the 23rd Annual Conference on Computer Graphics and Interactive Techniques, pages 99–108, 1996. DOI: 10.1145\/237170.237216.])
#refentry("[4]", [Lee, W.-J., Liktor, G., and Vaidyanathan, K. Flexible ray traversal with an extended programming model. In SIGGRAPH Asia 2019 Technical Briefs, pages 17–20, 2019. DOI: 10.1145\/3355088.3365149.])
#refentry("[5]", [Lloyd, B., Klehm, O., and Stich, M. Implementing stochastic levels of detail with Microsoft DirectX Raytracing. https:\/\/developer.nvidia.com\/blog\/implementing-stochastic-lod-with-microsoft-dxr, June 15, 2020.])
#refentry("[6]", [Luebke, D., Reddy, M., Cohen, J., Varshney, A., Watson, B., and Huebner, R. Level of Detail for 3D Graphics. Morgan Kaufmann, 1st edition, 2012.])
#refentry("[7]", [Microsoft. DirectX Raytracing (DXR) functional spec. https:\/\/microsoft.github.io\/DirectX-Specs\/d3d\/Raytracing.html, 2021.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
