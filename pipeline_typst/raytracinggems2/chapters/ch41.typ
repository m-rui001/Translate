// 第 41 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(41, [实用的空间哈希表更新])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Pascal Gautron　NVIDIA
]
Pascal Gautron　NVIDIA

#heading(level: 2)[摘要]
空间哈希是存储稀疏空间数据的高效方法，便于合并属性相似区域的信息。尽管核心非常简单，该技术需要仔细实现才能获得高效率。本章先考虑一些关键原则与实现方面。原始空间哈希最初局限于存储可用原子调用更新的简单数据类型；本章第二部分增加对哈希映射中任意数据存储的支持，同时仍保证更新的原子性——通过即时为每条目生成变更列表实现。

#heading(level: 2)[41.1　引言]
41.1　引言

#heading(level: 2)[41.2　空间哈希]
41.2　空间哈希

#heading(level: 3)[41.2.1　条目分配]
41.2.1　条目分配：空间哈希函数 H 基于对三维点 P 的各坐标依次应用简单的一维整数哈希函数 h：H(P) = h(⌊Pz\/d⌋ + h(⌊Py\/d⌋ + h(⌊Px\/d⌋)))。　(41.1)

#fig([图 41-2], [用线性搜索时，映射到条目 e 的冲突条目被存为相邻条目中的 en，形成致密块；在同一区域再加入条目会导致找到空槽前需多次搜索（上）。使用再哈希时，冲突条目……], image("../figures/ch41_fig02.png", width: 11.98cm))
#note([散布在地图中,从而降低冲突率并保持哈希表均匀性(下)。])
其中 d 为离散化步长（即体素大小）。整数哈希函数 h 可任选，如 Wang 哈希 \[9\]。算法可在索引 H(P) mod s（s 为哈希映射条目数）处存储相关体积的光传输数据。冲突通过用式 41.1 与另一整数哈希函数（如 XOR shift \[7\]）计算并存储第二哈希索引（校验和）来检测。向哈希映射添加新条目时，先用主哈希函数算索引，再生成校验和与索引处存储的校验和比较；若条目非空且校验和不同则发现冲突。概念上等价于使用 64 位哈希索引。注意虽未检测到的冲突（哈希与校验和索引都相同）极不可能，理论上仍可能，但我们在实际场景中未发现。最简单的冲突缓解技术是线性搜索扫描哈希映射找空条目：缓存友好，但对应冲突的区域会变得非常致密，从而引入来自无关区域的进一步昂贵冲突（图 41-2）。再哈希则重新应用哈希函数生成另一个不连续索引（图 41-3）：虽影响缓存一致性，但保持分布均匀，测试中整体性能更高。

#heading(level: 3)[41.2.2　改进哈希函数]
41.2.2　细化哈希函数：上述空间哈希函数把场景细分为等大常体素。类似双边滤波 \[8\]，可通过加入法线等额外条件细化哈希函数：HN(P, n) = h(⌊nz·dN⌋ + h(⌊ny·dN⌋ + h(⌊nx·dN⌋ + H(P))))，　(41.2)　其中 dN 为法线向量分量的离散化常数。也可在哈希函数中加入 LOD 索引并调整空间离散化，从而在哈希映射中存储多细节层次（LOD）。如图 41-4 所示，加入这些条件需分配额外哈希条目来表示最终图像中可见的点；这也导致内存访问更不连贯，因此必须权衡每个新增条件的成本收益。

#fig([图 41-3], [分配哈希条目并缓解冲突的过程。], image("../figures/ch41_fig03.png", width: 11.98cm))

#heading(level: 3)[41.2.3　在哈希表中存储信息]
41.2.3　在哈希映射中存储信息：每个哈希映射条目含信息（本章也称其载荷）。例如载荷可以是浮点 RGB 辐照度值与表示辐照度估计所用光线数的计数。由于多个线程可能同时修改一条目（如追踪更多光线），载荷直接用原子函数修改……

#fig([图 41-4], [哈希索引计算（伪彩色显示）扩展为包含法线，确保哈希条目内点位于朝向相近的表面；通过加入 LOD 索引并调整……，条目世界空间大小随观察距离自适应。], image("../figures/ch41_fig04.png", width: 12.14cm))
#fig([图 41-5], [原始空间哈希算法用原子函数即时更新哈希条目，可能导致高原子压力与数据结构限制。], image("../figures/ch41_fig05.png", width: 12.47cm))
#note([离散化尺寸也纳入哈希函数。])
……（图 41-5）。注意对全局内存单一地址发出大量原子操作可能在图形硬件上造成性能损失，尤其当哈希映射条目覆盖图像许多像素且载荷变复杂时。更多实现细节强烈建议读者参考 Binder……

#fig([图 41-6], [为每个更新线程生成更新步骤的变更请求，哈希头记录最后触及每条目的变更请求索引；每个变更请求更新该跟踪器并保存其先前值。], image("../figures/ch41_fig06.png", width: 11.98cm))
#heading(level: 2)[41.3　复杂数据存储与更新]
41.3　复杂数据存储与更新

#note([脚注 1:为清晰按线程号排序操作;实际顺序由硬件调度器决定。])
#fig([图 41-7], [提交步骤先获取给定哈希的最后更改请求索引……], image("../figures/ch41_fig07.png", width: 11.98cm))

#heading(level: 2)[41.4　实现]
#heading(level: 3)[41.4.1　数据结构]
41.4　实现

#fig([图 41-8], [更改请求的生成。], image("../figures/ch41_fig08.png", width: 11.98cm))

#heading(level: 3)[41.4.2　哈希条目分配]
41.4.2　哈希条目分配：空间哈希第一步是确定每个着色点对应哈希条目；找到合适条目（空或校验和相同）后，重置变更跟踪器 lastChange ← `NO_PRECEDENT`，变更请求与受触及哈希条目计数器也重置为 0。

#heading(level: 3)[41.4.3　请求更改]
41.4.3　请求变更：生成要存入哈希映射的信息（如通过光线追踪计算入射辐射亮度）后，递增计数器在变更列表保留一项；随后取 lastChange 当前值并原子替换为新变更请求索引。若这是该哈希条目的首个变更请求（$"lastChange" == "NO"_("PRECEDENT")$），把哈希条目索引加入受触及条目列表（图 41-8）。与原空间哈希方案一样，多线程可能同时修改条目 lastChange；但基于变更列表的方法无论载荷多大都只用一次原子交换调用，对更复杂数据扩展性更好。

#fig([图 41-9], [把变更列表最终写入哈希映射，并传播到更粗 LOD。], image("../figures/ch41_fig09.png", width: 11.98cm))

#heading(level: 3)[41.4.4　提交更改请求]
41.4.4　提交变更请求：每个受触及条目的头链接到最后的相关变更请求，后者又间接链接到该条目所有其他变更请求。理想情况下可把所有变更请求的贡献合并为一个再提交进哈希映射，从而通过把大部分工作集留在本地内存减少全局内存流量（图 41-9）；否则变更须串行写入哈希映射，引入额外成本。

#heading(level: 3)[41.4.5　向更粗 LOD 传播]
41.4.5　向更粗 LOD 传播：空间哈希可通过在哈希函数中加入 LOD 索引隐式存储多分辨率数据（图 41-1）\[2\]。把信息从细 LOD 传播到粗 LOD，并利用该方法在局部权衡噪声与空间精度，可获得进一步效率 \[4\]。粗 LOD 的载荷是细 LOD 采样的副产品：每次追踪新样本时，其贡献也写入更粗 LOD。由于使用粗 LOD 意味着触及更少条目且每个覆盖许多像素，每像素生成一个变更请求会导致只有少数线程处理很长的变更列表，从而在运行数千线程的现代硬件上利用率低下。多数情况下变更请求可以合并；如上节所述，这种合并能力是更新机制高效的关键。变更列表提交到其细 LOD 条目后，为同一位置在粗 LOD 创建单个合并变更请求；这需分配第二个变更列表记录这些变更，并引入两个额外通道：清理通道清除所有受触及条目的变更跟踪器，传播通道从新变更列表构建受触及条目列表，然后可对新生成的变更列表应用提交通道；如有必要可对更粗 LOD 重复该过程。

#fig([图 41-10], [对环境光遮蔽，每个哈希条目用 32 位存储遮蔽与样本计数。], image("../figures/ch41_fig10.png", width: 12.49cm))

#heading(level: 2)[41.5　应用]
41.5　应用

#heading(level: 3)[41.5.1　环境光遮蔽]
41.5.1　环境光遮蔽：环境光遮蔽（AO）是很有用的全局光照近似，环境项根据遮挡几何体的邻近程度调制。此情形每个哈希条目载荷含……（图 41-10）。

#fig([图 41-11], [我们的更新方案性能与使用简单数据类型的原子更新相当（如环境光遮蔽，左），同时把空间哈希映射的存储能力扩展到更复杂载荷，如 16 位……], image("../figures/ch41_fig11.png", width: 11.98cm))
AO　IBL

#note([浮点数据(基于图像的照明,右)。])
由于其简单性，只要样本数不超过 65,535，该载荷结构可直接用单个无符号整数 atomicAdd 更新。我们在含 3.04 亿三角形的 CAD 场景中对比直接更新与我们的方法（图 41-11）；AO 计算算法其他方面相同，两种技术每帧总渲染时间等价：直接更新 7.04 ms，基于变更列表的技术 7.01 ms。尽管列表管理引入一些开销，但被 LOD 传播中降低的原子压力抵消。我们的算法已集成到业界标准 Dassault Systèmes 3DEXPERIENCE 平台的实时视口中（图 41-12）。

#heading(level: 3)[41.5.2　环境光照：该应用考虑由球形环境投射的阴影计算，哈希映射条目载荷为对应位置处累积的辐照度值。为降低哈希映射内存占用，载荷定义为 64 位（图 41-13）；加上每条目 64 位头，典型 500 万条目的哈希映射中，128 位条目共占 80 MB 内存。GLSL 目前不支持 f16vec3 类型的原子操作，因此我们的方案是高效更新的唯一选择。]
图 41-12　我们的算法（上）已集成到 Dassault Systèmes 3DEXPERIENCE 平台作为 SSAO（下）的替代方案；渲染模型含 5000 万三角形。（模型由 Rimac Automobili 提供。）

#fig([图 41-12], [我们的算法（上）已集成到 Dassault Systèmes 3DEXPERIENCE 平台中，作为 SSAO（下）的替代方案。渲染模型包含 5000 万个三角形。（模型由 Rimac Automobili 提供。）], image("../figures/ch41_fig12.png", width: 12.01cm))
#fig([图 41-13], [环境光照需累积浮点值，为性能以 16 位存储。], image("../figures/ch41_fig13.png", width: 12.01cm))
#heading(level: 2)[41.6　结论]
41.6　结论


#heading(level: 2)[参考文献]
#refentry("[1]", [Bavoil, L., Sainz, M., and Dimitrov, R. Image-space horizon-based ambient occlusion. In ACM SIGGRAPH 2008 Talks, 22:1, 2008. DOI: 10.1145\/1401032.1401061.])
#refentry("[2]", [Binder, N., Fricke, S., and Keller, A. Fast path space filtering by jittered spatial hashing. In ACM SIGGRAPH 2018 Talks, 71:1–71:2, 2018. DOI: 10.1145\/3214745.3214806.])
#refentry("[3]", [Bitterli, B., Wyman, C., Pharr, M., Shirley, P., Lefohn, A., and Jarosz, W. Spatiotemporal reservoir resampling for real-time ray tracing with dynamic direct lighting. ACM Transactions of Graphics (Proceedings of SIGGRAPH), 39(4):148:1–148:17, 2020. DOI: 10.1145\/3386569.3392481.])
#refentry("[4]", [Gautron, P. Real-time ray-traced ambient occlusion of complex scenes using spatial hashing. In ACM SIGGRAPH 2020 Talks, 5:1–5:2, 2020. DOI: 10.1145\/3388767.3407375.])
#refentry("[5]", [Goral, C. M., Torrance, K. E., Greenberg, D. P., and Battaile, B. Modeling the interaction of light between diffuse surfaces. In SIGGRAPH ’84: Proceedings of the 11th Annual Conference on Computer Graphics and Interactive Techniques, pages 213–222, 1984. DOI: 10.1145\/800031.808601.])
#refentry("[6]", [Jensen, H. W. Realistic Image Synthesis Using Photon Mapping. A K Peters, 2001.])
#refentry("[7]", [Marsaglia, G. XORShift RNGs. Journal of Statistical Software, 008(i14), 2003. https:\/\/EconPapers.repec.org\/RePEc:jss:jstsof:v:008:i14.])
#refentry("[8]", [Tomasi, C. and Manduchi, R. Bilateral filtering for gray and color images. In Sixth International Conference on Computer Vision, pages 839–846, 1998. DOI: 10.1109\/ICCV.1998.710815.])
#refentry("[9]", [Wang, T. Integer hash function. https:\/\/gist.github.com\/badboy\/6267743, 1997.])
#refentry("[10]", [Ward, G., Rubinstein, F., and Clear, R. A ray tracing solution for diffuse interreflection. In SIGGRAPH ’88: Proceedings of the 15th Annual Conference on Computer Graphics and Interactive Techniques, pages 85–92, 1988. DOI: http:\/\/doi.acm.org\/10.1145\/54852.378490.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
