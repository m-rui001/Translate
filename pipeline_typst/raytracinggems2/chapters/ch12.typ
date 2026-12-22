// 第 12 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(12, [运动模糊的边角情形])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Christopher Kulla（Epic Games \/ Sony Imageworks）、Thiago Ize（Autodesk）
]
#heading(level: 2)[摘要]
本章介绍光线追踪中处理运动模糊加速结构若干边界情形的高效方法：不同时间区间采样几何体的处理；如何高效包围同时经历线性变换与线性形变的几何体运动；以及一种帮助表面积启发式适应非相干运动的 BVH 构建启发式。

#heading(level: 2)[12.1　引言]
运动包围体层次（MBVH）加速结构 \[2\] 是现代生产级光线追踪器的基石。基本概念可用简单线性运动说明：传统 BVH 的单个包围盒被一对包围盒取代，分别包围运动的两个端点；渲染时用光线时间插值出该次求交测试的包围盒（图 12-1）。现代光线追踪硬件（如 NVIDIA Ampere 架构）甚至包含硬件加速运动模糊。较少讨论的是多段运动模糊的实际问题，特别是场景中各物体运动关键帧数量奇偶不一的组合。例如早期论文 \[4\] 建议底层加速结构用 MBVH、顶层加速结构不用（顶层可能混合不同关键帧数的物体）；这会对性能产生灾难性影响，因为快速运动会产生非常大且大量重叠的包围盒。

#fig([图 12-1], [MBVH 在树每一层使用一对轴对齐包围盒，可按光线时间线性插值，得到运动图元的紧致包围。], image("../figures/ch12_fig01.png", width: 11.98cm))
经典运动空间 BVH（MSBVH）论文 \[3\] 假定所有运动段数都是 2 的幂，使时间线均匀划分并可共享部分包围盒。时空 BVH（STBVH）\[13\] 通过引入沿时间域的新分割类型、并扩展构建算法使用时间感知表面积启发式来判断何时有利，放宽了该假设。我们重新审视该主题，特别说明预先分割时间区间如何带来总体更简单的实现（12.2 节），可能有利于硬件实现。一个重要实现细节是高效包围线性运动与线性变换的组合：调查若干流行开源实现后，我们发现它要么被忽略，要么用过于通用的方法处理；12.3 节给出特别简单的实现。最后说明非相干运动对性能的巨大影响，12.4 节提出一种简单构建时启发式，可显著改善这些情形的性能。这些方法已在 Sony Pictures Imageworks 与 Autodesk Arnold 渲染器中成功使用。

#heading(level: 2)[12.2　处理不同运动采样数]
#heading(level: 3)[12.2.1　动机]
12.2.1　动机：电影制作管线常合并由多部门大量美术师创作的场景，多种来源有时会使合成场景中的物体在不同时间点被采样；且少数物体常需要比其他物体更多运动关键帧。例如旋转的车轮或螺旋桨可能需要大量变换采样，而角色运动或流体模拟可能只需线性运动（两个采样）。渲染 API 与文件格式早已认识到这种灵活性需求，从 RenderMan Interface \[10\] 允许通过 MotionBegin\/MotionEnd 指定任意时间采样开始；如今 Alembic 与 USD 都支持以任意粒度存储时间采样数据。Embree \[12\]、OptiX \[8\] 等现代光线追踪 API 支持用任意起止时间描述几何体，但都要求采样均匀间隔。实践中这一限制合理，否则需处理不同物体间的非均匀加速，从而排除下文方法。

#heading(level: 3)[12.2.2　时间采样均匀化]
12.2.2　时间采样均匀化：处理单个几何体上的时间采样很简单，只需查找包围当前光线时间的运动采样索引。更复杂的是把起止时间不同的物体合并到单一结构。我们提出取所有时间采样的并集（图 12-2），把时间线分解为不重叠的片段。若各物体起止时间或采样数不对齐，一般会产生非均匀时间间距；但仍可用简单查找为任意时间的光线找到最近两个时间值。构建 MBVH 结构前，我们取所有时间采样的并集并按当前相机快门裁剪；对每对相邻时间采样可构建一个普通 MBVH 段。图 12-2 示例中顶层 BVH 需要 5 个时间采样，共 4 棵 MBVH 树。为每个 BVH 准备包围盒时，只需向每个物体询问指定时刻的包围盒。事实上许多生产渲染器不仅允许物体形变按时间采样，也允许其变换矩阵按时间采样，因此采样并集应同时考虑二者；询问物体某瞬间的位置时，必须同时提供插值后的物体空间包围盒与插值变换。关键帧非均匀分布由遍历时简单查找包围区间并把光线导向相应树来处理；顶层树遍历到某物体时，用原始时间索引该物体级 BVH，后者按该物体自身频率采样。

#fig([图 12-2], [动画软件通常以帧为单位表示时间。几何体可在这些帧或帧间被采样以获得更高精度。生产渲染器导入场景时，不同几何元素可能在不同时间被采样……], image("../figures/ch12_fig02.png", width: 11.98cm))
#note([速率不同,导致顶层加速结构采样间距不均。])
为叙述简便，我们假定每个时间段各有一棵 BVH 树。更精细的策略是使用 STBVH \[13\]，对所有采样用单棵树，可能更省内存，但需更细致调优以确保快速运动变化被高效处理；其缺点是非均匀时间间距的处理会渗入遍历逻辑。使用 MBVH 数组可把非均匀采样间距处理留在核心遍历逻辑之外，实现更简洁。12.2.3　运动区间剪枝：按上节方案，顶层加速结构某些时间区间在实践中可能永远不可达——图 12-2 中所有物体采样并集与顶层 BVH 所需采样已体现这一点。再举一个具体例子：混合来自两个来源的数据——从动画软件按整数帧导出的角色，以及用速度与加速度向量表示的粒子模拟（后者常见，因为粒子数通常逐帧变化，难以直接插值）。此时渲染器（或喂给渲染器的应用）会即时由速度、加速度合成运动采样，合成应利用当前相机快门以最大化采样价值。例如导出动画第 110 帧的运动模糊，快门区间设为 \[109.4, 110\]：角色运动采样为 {109.0, 110.0}，而粒子数据在快门开闭之间合成，假设需 4 个采样，则粒子数据为 {109.4, 109.6, 109.8, 110.0}；场景采样最终并集为 {109.0, 109.4, 109.6, 109.8, 110.0}。若按段朴素构建会得到 4 个结构，但由于快门原因第一个永远不会被访问，因此可从集合中剪枝该区间。在采样数和居中快门区间有更多组合的一般配置下，这种剪枝可节省大量开销。

为简化说明,以上假设每个时间段各自独立处理。

#fig([图 12-3], [线性形变与线性矩阵插值组合可产生二次运动路径。], image("../figures/ch12_fig03.png", width: 11.98cm))
#heading(level: 2)[12.3　组合变换运动与形变运动]
多数 MBVH 实现面向线性运动。然而当同时存在变换与形变运动模糊时，运动路径可能弯曲（图 12-3）。这里以线性插值矩阵变换线性插值点为例：P(t) = (1 – t)P0 + tP1，　(12.1)　M(t) = (1 – t)M0 + tM1。　(12.2)　这种矩阵插值虽有些朴素，但优点是无论变换如何都只产生纯线性运动；更具表现力的矩阵分解与插值技术会产生弯曲运动模糊，需要更复杂分析。关于这些高阶技术，可参考《Physically Based Rendering》中关于动画变换的讨论 \[9, 第 2.9 章\]。值得指出：先分解矩阵再插值各分量，通常与逐层插值变换矩阵层次不等价，因此某些渲染软件需为用户提供额外控件来提示旋转轴心位置等。联立式 12.1 与 12.2 得点在世界空间中的运动（实例级加速结构必须在此构建）。

#fig([图 12-4], [抛物线弧总可由两条平行线（式 12.5 与 12.6）包围。横轴为时间 t ∈ \[0, 1\]，纵轴为……], image("../figures/ch12_fig04.png", width: 11.98cm))
#align(center, image("../figures/ch12_eq05.png", width: 11.75cm))
#note([三个空间坐标;两条平行线可视为沿 t 的一维包围区间插值;无论抛物线形状如何,一条线插值端点,另一条与曲线相切。])
展开表达式可见它是二次弧：M(t)P(t) = ((1 – t)M0 + tM1)((1 – t)P0 + tP1) = A + tB + t²C，其中 A = M0P0，　(12.3)　B = M0(P1 – 2P0) + M1P0，　C = (M0 – M1)(P0 – P1)。已知变换后的点描出抛物线弧，现在要用紧致线性包围盒包围该运动。区间 \[0, 1\] 上的二次多项式可由两条平行线紧致包围（图 12-4）：f(t) = a + tb + t²c，　(12.4)　l0(t) = a + t(b + c)，　(12.5)　l1(t) = a + t(b + c) – (1\/4)c。　(12.6)　结合式 12.5、12.6 的推导并注意 A + B + C = M1P1，得到弧 M(t)P(t) 的包围线：L0(t) = (1 – t)M0P0 + tM1P1，　(12.7)　L1(t) = L0(t) – Δ，　(12.8)　Δ = (1\/4)(M0 – M1)(P0 – P1)。　(12.9)

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 12-1　Listing 12-1. 用插值矩阵变换插值包围盒。]
```
  void transformMovingAABB(
        const AABB objBox[2],
        const mat4 m[2],
        AABB worldBox[2])
  {
     // Precompute difference matrix (3x3 is sufficient).
     const mat3 diff = 0.25f * (mat3(m[0]) - mat3(m[1]));
     worldBox[0].reset();
     worldBox[1].reset();
     // Loop over axis-aligned bounding box corners.
     for (int i = 0; i < 8; i++) {
        vec3 p0 = objBox[0].corner(i);
        vec3 p1 = objBox[1].corner(i);

        // Transform each endpoint.
        vec3 m0p0 = m[0] * p0;
        vec3 m1p1 = m[1] * p1;

        // Tweak for quadratic arcs.
        vec3 delta = diff * (p0 - p1);

        // Grow output boxes.
        worldBox[0].expand(m0p0);
        worldBox[0].expand(m0p0 - delta);
        worldBox[1].expand(m1p1);
        worldBox[1].expand(m1p1 - delta);
     }
  }
```
从最终结果看，式 12.7 就是端点的线性插值；式 12.9 的偏移 Δ 正是捕获二次弧所需的偏移。还可看到仅当 Δ ≠ 0（即 M0 ≠ M1 且 P0 ≠ P1）时才出现二次弧。事实上这里只涉及矩阵的左上 3×3 部分，因为 P0 – P1 是向量；因此只有变换的缩放与旋转部分会产生这种非线性行为。最后给出顶层 BVH 构建语境下该逻辑的简单实现：给定矩阵对 M 与物体包围盒 B，清单 12-1 返回世界空间中的一对包围盒，线性包围变换后盒体扫出的弯曲路径。

#heading(level: 2)[12.4　非相干运动]
最后讨论的边界情形是非相干运动：粗略地说，就是在某个关键帧彼此靠近的图元在下一个关键帧相距很远，反之亦然。这在无运动模糊的动画中是已知问题：关键帧间 BVH 重拟合可能生成慢速 BVH，常通过完全重建解决 \[7\]（也存在部分重建 \[6\]）。改变 BVH 拓扑的方法不易用于 MBVH，因为其 BVH 插值本质上是在拓扑相同的两个关键帧之间按需重拟合插值。MBVH 构建中评估表面积启发式（SAH）时，常只考察单一时刻以简化问题；与非运动 BVH 重拟合一样，一种通常有效的朴素做法是用第一个时间采样的包围信息计算 SAH，并把拓扑决策沿用到第二个关键帧。若干论文 \[5, 13\] 建议改用两个包围的平均值计算 SAH。但如图 12-5 所示，这种简单策略有时会失败，导致所得树对远离 SAH 评估时刻的光线非常差。借鉴动画但非运动 BVH 文献，一种可能改进是扩展 SAH 同时考虑线性运动两端 \[11, 1\]，但额外计算与数据会拖慢构建性能。考虑到 MBVH 通常只捕获不到 40 ms 的运动（24 FPS 电影渲染时），绝大多数运动是相干的，因此……

#fig([图 12-5], [某一瞬间良好的图元划分在快速运动下可能任意恶化；若 BVH 构建只考虑单一时刻，会严重影响遍历性能。], image("../figures/ch12_fig06.png", width: 11.98cm))
……在常见情况下，BVH 构建多花的计算时间很可能无法由渲染时间的小幅加速抵消，尤其当首像素时间也很重要时。类似地，STBVH 等采用时间分割的更复杂结构也带来多数情况下不必要的额外复杂度。我们的目标是调整标准层次构建来改善少见的非相干运动，而不对遍历逻辑增加新要求，也不想损害常见（图元运动基本相干）情形的性能。我们发现，按常规度量 SAH、但在构建层级间切换关键帧，就能获得树质量的大部分改善，同时不影响构建性能或相干运动的渲染时间。若当前评估关键帧下是叶，则切换到另一关键帧，看是否可进一步细分。注意当关键帧数少于树深度时效果最好，使所有关键帧都能多次影响构建；这一限制并不苛刻，因为动画师与物理模拟在 40 ms 窗口内通常运动相干。尽管方案简单，取得的加速可能非常显著。该优化源于一个粒子运动海沫渲染（图 12-6，简单着色）：使用生产着色器与采样率时，其渲染时间原本长到美术师无法等待完成；优化后美术师能渲染完成，并发现非相干粒子运动源于向渲染器发送数据的代码中粒子索引有 bug。表 12-1 给出仅 1 spp、简单着色下的渲染时间，加速可达数个数量级。对这类退化情形保持鲁棒……

#fig([图 12-6], [虽然关键帧 0（左）与关键帧 1（右）看起来相似，但点之间的插值（中）是在随机点对之间进行的，导致极端非相干运动。这种数据提交错误很难发现，因为场景无法正常渲染……], image("../figures/ch12_fig07.png", width: 11.98cm))
#note([没有我们的启发式时在合理时间内完成。])
……对渲染器的感知鲁棒性极其重要。注意在该极端示例中，虽然我们的启发式在只渲染关键帧 0 时反而更慢，但在随机时间值下性能一致；相反，只考虑单一时刻的启发式仅在该时刻附近性能高，其他时刻都慢得多。第二个示例来自实际电影制作：某场景中美 artists 报告单帧渲染比动画其余帧慢得多；细查发现角色头发在该帧内发生快速变化（图 12-7）。同样，没有本文启发式，该帧慢到甚至无法检查图像是否……

#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 12-1　快门区间固定于关键帧 0、在关键帧 0 与 1 间均匀插值或固定于关键帧 1 时的渲染时间。Seafoam 以 1 spp 渲染，Storks 使用自适应采样使所有图像噪声水平相同；两者均用简单着色。传统构建……]
#fig([图 12-7], [本例出自电影《Storks》，角色头发以 B 样条曲线建模，在两个运动关键帧之间经历快速亚帧过渡。（图片由 Warner Animation Group 提供。©2016 Warner Bros. Ent. Inc. 保留所有权利。）], image("../figures/ch12_fig08.png", width: 12.47cm))
传统　交替关键帧　快门区间 0　\[0, 1\]　1　0　\[0, 1\]　1　Seafoam CPU 0.1 s 221 s 1137 s 2.7 s 1.3 s 1.1 s　Seafoam RTX 8000 0.2 s 111 s 443 s — — —　Seafoam RTX 3080 0.1 s 27 s 101 s — — —　Storks CPU 13 s 101 s 185 s 14 s 25 s 19 s　Storks RTX 8000 14 s 88 s 185 s — — —　Storks RTX 3080 15 s 22 s 28 s — — —

#note([CPU 方法用 key 0 建 BVH,GPU 用标准 OptiX 6.8 Trbvh;截至出版 OptiX 无交替 key 构建,故不报告其结果。])

#heading(level: 2)[12.5　结论]
本章技术涵盖运动模糊加速结构中一些较少讨论的方面。未来数年，随着光线追踪 API 与硬件实现接管光线求交的底层细节，此类边界情形的讨论预计对建立各实现的最佳实践仍然具有意义。

#heading(level: 2)[参考文献]
#refentry("[1]", [Bittner, J. and Meister, D. T-SAH: Animation optimized bounding volume hierarchies. Computer Graphics Forum, 34:527–536, 2015. DOI: 10.1111\/cgf.12581.])
#refentry("[2]", [Christensen, P. H., Fong, J., Laur, D. M., and Batali, D. Ray tracing for the movie ‘Cars’. In Proceedings of IEEE Symposium on Interactive Ray Tracing, pages 1–6, 2006. DOI: 10\/bmph7q.])
#refentry("[3]", [Grünschloß, L., Stich, M., Nawaz, S., and Keller, A. MSBVH: An efficient acceleration data structure for ray traced motion blur. In Proceedings of High Performance Graphics, pages 65–70, 2011. DOI: 10.1145\/2018323.2018334.])
#refentry("[4]", [Hanika, J., Keller, A., and Lensch, H. P. A. Two-level ray tracing with reordering for highly complex scenes. In Proceedings of Graphics Interface, pages 145–152, 2010.])
#refentry("[5]", [Hou, Q., Qin, H., Li, W., Guo, B., and Zhou, K. Micropolygon ray tracing with defocus and motion blur. ACM Transactions on Graphics (Proceedings of SIGGRAPH), 29(4):64:1–64:10, 2010. DOI: 10.1145\/1833349.1778801.])
#refentry("[6]", [Kopta, D., Ize, T., Spjut, J., Brunvand, E., Davis, A., and Kensler, A. Fast, effective BVH updates for animated scenes. In Proceedings of the Symposium on Interactive 3D Graphics and Games, pages 197–204, 2012.])
#refentry("[7]", [Lauterbach, C., Yoon, S.-E., Tuft, D., and Manocha, D. RT-DEFORM: Interactive ray tracing of dynamic scenes using BVHs. In Proceedings of IEEE Symposium on Interactive Ray Tracing, pages 39–46, 2006. DOI: 10.1109\/RT.2006.280213.])
#refentry("[8]", [Parker, S. G., Bigler, J., Dietrich, A., Friedrich, H., Hoberock, J., Luebke, D., McAllister, D., McGuire, M., Morley, K., Robison, A., and Stich, M. OptiX: A general purpose ray tracing engine. ACM Transactions on Graphics (Proceedings of SIGGRAPH), 29(4):66:1–66:13, July 2010. DOI: 10\/frf4mq.])
#refentry("[9]", [Pharr, M., Jakob, W., and Humphreys, G. Physically Based Rendering: From Theory to Implementation. Morgan Kaufmann, 3rd edition, 2016.])
#refentry("[10]", [Upstill, S. The RenderMan Companion: A Programmer’s Guide to Realistic Computer Graphics. Addison-Wesley Longman Publishing Co., Inc., 1989.])
#refentry("[11]", [Wald, I., Boulos, S., and Shirley, P. Ray tracing deformable scenes using dynamic bounding volume hierarchies. ACM Transactions on Graphics, 26(1):1–18, 2007. DOI: 10.1145\/1189762.1206075.])
#refentry("[12]", [Wald, I., Woop, S., Benthin, C., Johnson, G. S., and Ernst, M. Embree: A kernel framework for efficient CPU ray tracing. ACM Transactions on Graphics (Proceedings of SIGGRAPH), 33(4):143:1–143:8, 2014. DOI: 10\/gfzwck.])
#refentry("[13]", [Woop, S., Áfra, A. T., and Benthin, C. STBVH: A spatial-temporal BVH for efficient multi-segment motion blur. In Proceedings of High Performance Graphics, 8:1–8:8, 2017. DOI: 10.1145\/3105762.3105779.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
