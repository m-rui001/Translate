// 第 4 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(4, [破解阴影终结者])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Johannes Hanika　KIT\/Weta Digital
]
Johannes Hanika　KIT\/Weta Digital

#heading(level: 2)[摘要]
用光线追踪生成阴影是获得精确直接光照的绝佳方法：在场景各种尺度上给出精确硬阴影，并从柔光箱光源获得漂亮的半影。然而存在一个由来已久、众所周知的问题：明暗交界线（terminator）问题。低细分率常常是降低整体渲染负载所必需的，尤其当动态几何体迫使每帧重建用于光线追踪的包围体层次时。这种粗糙细分通常靠使用平滑着色、采用插值顶点法线来弥补。几何法线与着色法线之间的不匹配会给光传输模拟带来各种问题。其一是，光线追踪非常精确再现的几何阴影（见图 4-1 左）实际上并不像我们想要的平滑效果（见图 4-1 右）。本章回顾并分析一种简单的“黑客式”方案来解决明暗交界线问题。与使用平滑但与几何不一致的着色法线类似，我们将使用与几何不一致、但能产生平滑阴影的着色点。我们展示这与二次 Bézier 曲面密切相关，但计算更便宜、更鲁棒。

#note([缓解这些问题的简单高效技巧(右)。])
#fig([图 4-2], [Blender 视口截图，用于可视化图 4-1 所用的网格和顶点法线。三角形来自扭曲的四边形，法线变化极其剧烈。倒角边界处，尤其是后方，有细小狭长的三角形……], image("../figures/ch04_fig02.png", width: 11.98cm))
#block(above: 0.5em, below: 0.5em, width: 88%)[#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 9.1pt)
图 4-2　在这个具体例子中，该形状只被非常粗糙地……]
#note([渲染中仍残留部分瑕疵。])
……法线平滑但与几何不一致；我们将使用与几何不一致、但能产生平滑阴影的着色点。我们说明这与二次 Bézier 曲面密切相关，但计算更便宜、更鲁棒。

#heading(level: 2)[4.1　引言]
在近 50 年的大部分时间里，光线追踪一直是渲染三维图像的优雅而通用的方法 \[1\]。多年来人们不断推动改进该技术的性能。最近出现了专用光线追踪硬件单元，甚至使该方法可用于实时应用。然而，由于它工作于能力的极限边缘，一些经典问题重新浮现。特别是低几何复杂度以及简单快速的近似带来的问题，与 20 世纪 80、90 年代社区所研究的问题惊人地相似。本章讨论其中之一：明暗交界线问题。在三维渲染中，几何体常表示为多边形网格；如今三角网格已是无处不在的选择。虽然四边网格常用于减少内存占用，但单个四边形内部通常按两个三角形处理（而非双线性面片）。因此这里限定讨论三角网格。它们可用于像图 4-1 这样的复杂形状，其细分与三角化方式如……

……细分所示。该网格包含细长三角形，且单个三角形内法线变化很大（图中以蓝色标出）。

#fig([图 4-3], [明暗交界线问题的两种表现形式。左：一个（非常）粗糙细分的球被照亮。我们试图近似的球面（虚线）应呈现平滑的阴影过渡，但本例中朝向眼睛的平坦三角形表面却会被渲染为……], image("../figures/ch04_fig03.png", width: 11.98cm))
#note([全黑;使用顶点法线(即 Phong 着色)平滑求值材质仍不能让阴影射线可见,须从虚线表面发射阴影射线;本章提出简单廉价方法。右:凹凸终结者问题源自几何法线(黑)与着色法线(蓝)定义的半球不匹配,即使平滑基础几何也存在。])
为隐藏由此产生的离散化伪影，传统上着色使用由三角形顶点法线经重心插值得到的法线 \[9\]。使用与几何表面法线不一致的法线会导致各种问题，例如光传输算子的对称性问题 \[13\]。Woo 等人 \[16\] 特别指出了光线追踪阴影的一个问题，我们在图 4-3 左再次说明。假设我们想渲染虚线所示的平滑表面，但精确表示的求交代价太高，于是用蓝色实线表示的三角网格代替。朝向左侧视点的那个三角形本应呈现平滑的着色过渡，从而较好地近似虚线表面；然而，由于它背对光源，会被渲染成完全黑色：从三角形表面向光源追踪的光线会正确而精确地报告该表面处于阴影中。这个问题已被充分理解，早在 1987 年就有人提出用用户给定的小 epsilon 把着色点推出三角形表面 \[11\]。若干年后，CPU 光线追踪取得显著进展 \[15, 2\]，低细分的物体开始对实时显示具有吸引力，而这类网格很容易暴露明暗交界线问题。因此，文献 \[7, 第 5.2.9 节\] 的附注中提出了一种确定自适应 epsilon 值的简单方法，作为廉价的权宜方案。本章将更深入地评估这一方法。

#heading(level: 2)[4.2　相关工作]
多年来，人们提出了许多处理着色法线问题的方法，大致可分为三类。第一类处理双向光传输中出现的几何项。Veach \[13\] 观察到着色法线会引入路径追踪与光线追踪之间的不一致性，他提出基于几何法线与着色法线余弦之比的修正因子。本章图像使用单向路径追踪器渲染，因此没有使用该修正因子；事实上，这里提出的方法与处理着色法线的多数情形一样，不满足互易性。第二类通过改变微表面材质模型的着色来柔化阴影交界线。这类方法源于这样一个观察：不同于几何法线的着色法线可以被纳入微表面模型，作为偏心的法线分布。这一想法可转化为一致的微表面模型 \[10\]，进而由第一性原理推导表面反射率。由于引入微表面的额外粗糙度会造成部分遮蔽，可以考虑微表面之间的多次散射以提亮外观。该技术已被简化以便实际采用，并经过改进以减少简化造成的伪影 \[3, 4, 5\]。这些方法还注意到，凹凸贴图会使反射率延伸到几何法线实际处于阴影中的区域（见图 4-3 中左侧两个不匹配的半球）。此时结果为黑色，但材质响应仍然明亮，造成生硬的着色不连续。给出的简单解决方法是引入阴影衰减项，确保材质计算平滑淡出到黑色，如图 4-4 所示。作为示例，我们实现了 Conty 等人 \[4\] 的方法。注意我们的材质是漫反射的，因此违反了他们对某一角范围内瓣能量捕获量的假设。于是，该方法虽移动了阴影区域，但幅度远远不够，至少对这种非常粗糙细分的几何体如此。我们在此能期望的最好结果，是把渐变压暗到足以完全掩盖粗糙三角形，但这与基础版本相比会导致显著的外观变化。从某种意义上说，Keller 等人 \[8, 图 21\] 也在改变材质模型：他们根据入射光线弯折着色法线，使得……

#fig([图 4-4], [图 4-3 所示问题在实际中的表现。上排：无凹凸贴图；左两幅：仅聚光灯直接光照；右两幅：含全局光照与环境贴图。注意球体底部的间接光照……], image("../figures/ch04_fig04.png", width: 11.98cm))
无修正　无修正　本文方法　本文方法

无修正　无修正　本文方法　本文方法　Conty 等人　Conty 等人　基础网格　基础网格

#note([图中均未推出着色点;下排应用凹凸贴图;技巧尽量保持表面外观;Conty 等 \[4\] 的阴影项对漫反射表面无帮助。])
……完美反射的光线仍恰好位于几何表面上方。这改变的是着色法线的半球，而我们在某种意义上改变的是几何法线的半球。至少我们确保部分阴影光线即使投射到几何表面之下也能得到非零结果。总的来说，在同时存在法线贴图和顶点法线时，很难构造一致的微表面模型，图 4-5 说明了这一点。Schüßler 等人 \[10\] 把表面切成类似菲涅耳透镜的微台阶，其中一侧（图中橙色）对应着色法线。为完善模型并使其物理一致，还需要另一种微面朝向（浅蓝色）来封闭表面。当两个三角形在同一顶点具有相同法线时，这些额外微面的朝向会产生不连续。另一方面，我们只想抹平几何阴影交界线，即我们更多处理的是阴影光线，而不是几何法线与着色法线的半球错位。这意味着我们可以对着色法线在整个三角形上缓慢平滑变化作出假设。因此，此处考察的技术不适用于……

#fig([图 4-5], [Schüßler 等人 \[10\] 的微表面模型在带顶点法线（蓝色）的顶点处。朝向着色法线的面（橙色）在顶点处平滑过渡（在此近距离视图中朝向相同方向）；然而与……正交的浅蓝色面……], image("../figures/ch04_fig05.png", width: 11.98cm))
#note([几何表面(虚线)会产生不连续外观。])
……法线贴图，但很可能可以与解决半球问题的微面模型结合。第三种方法是显而易见的选择：通过更细的细分来解决粗糙细分问题。一种密切相关的技术称为 PN 三角形 \[14\]：从顶点和法线构造 Bézier 面片，通常用三次版本 \[12\]。Van Overveld 与 Wyvill \[12\] 也提到可以二次版本，这与本章考察的技术更接近。主要区别在于我们不想细分，只想修正阴影。

#heading(level: 2)[4.3　事后移动交点]
作为修正粗糙细分几何体生硬阴影的一种最小侵入改动，我们只想把主交点移离三角形，理想情况下移到某个平滑自由曲面（即图 4-3 中的虚线表面）上。为此，我们来看如何由顶点和顶点法线构造简单二次 Bézier 面片。图 4-6 左侧给出顶点为 A、B、C，交点为 P 的三角形，以及重心坐标 u、v、w 的示意。为在该二次 Bézier 面片上构造点 P′，我们使用 de Casteljau 算法。首先构造额外的控制点 AB、BC、CA。如何构造有一定自由度，文献 \[14, 12\] 已有讨论。然后用重心坐标 u、v、w，分别从三个三角形 (A, AB, CA)、(AB, B, BC)、(CA, BC, C) 计算三个附加顶点 A′、B′、C′。这三个新点构成另一个三角形，再用重心坐标 u、v、w 插值一次，最终得到 P′。

#fig([图 4-6], [左：三角形内命名约定的示意。右：de Casteljau 算法重心版本的……], image("../figures/ch04_fig06.png", width: 11.98cm))
#align(center, image("../figures/ch04_eq07.png", width: 11.39cm))
#note([重心 Bézier 片由角点 A、B、C 及额外节点 AB、BC、CA 定义;这些点一般不位于三角形 ABC 平面内。])
来看看如何放置 AB 等额外控制点。面片之间不应有裂缝，因此其位置只能依赖边上可用的数据，例如 A、B、nA、nB。注意，即使如此，若把真正的 Bézier 面片作为几何体，在网格为同一顶点在不同面上定义不同法线的折痕处也可能张开裂缝。若只移动阴影光线起点，这不成问题。例如，可以把 AB 放在三个平面的交点：A 点以 nA 为法线的切平面、B 点以 nB 为法线的切平面，以及过 (A+B)\/2、法线沿边 B – A 方向的半平面。这三个条件得到一个 3 × 3 线性方程组；需要一定计算量，而且可能不存在唯一解。不如来看文献 \[7, 第 5.2.9 节\] 提出的简单技术。其步骤在思路上类似刚才讨论的二次 Bézier 面片，伪代码见清单 4-1：先构造一个中间三角形，再通过重心坐标 u、v、w 插值把最终点 P′ 放入其中。与二次面片的区别在于该三角形的构造方式（代码中命名为 tmpu、tmpv、tmpw）。为避免在每条边上引入额外控制点，算法如下进行：计算从三角形每个角到平坦交点 P 的向量，然后把它投影到该角处的切平面上。图 4-7 右说明了这一点。该过程非常简单高效，但具有一些不同于真正 Bézier 曲面的性质，下面将讨论。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 4-1　Listing 4-1. 文献 \[7\] 所述简单着色点偏移过程的伪代码。]
```
  // get distance vectors from triangle vertices
  vec3 tmpu = P - A, tmpv = P - B, tmpw = P - C
  // project these onto the tangent planes
  // defined by the shading normals
  float dotu = min(0.0, dot(tmpu, nA))
  float dotv = min(0.0, dot(tmpv, nB))
  float dotw = min(0.0, dot(tmpw, nC))
  tmpu -= dotu*nA
  tmpv -= dotv*nB
  tmpw -= dotw*nC
  // finally P' is the barycentric mean of these three
  vec3 Pp = P + u*tmpu + v*tmpv + w*tmpw
```
#fig([图 4-7], [左：二次 Bézier 面片（w = 0 情形）的二维侧视可视化，显示 A 与 B 之间的连线。重心坐标 (u, v) 对该二维切片有意义：de Casteljau 先按 v:u 插值 A 与 AB，以及 AB 与 B……], image("../figures/ch04_fig08.png", width: 11.98cm))
#block(above: 0.5em, below: 0.5em, width: 88%)[#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 9.1pt)
图 4-8　]
AB　P'　P'　A　B　A　v　P　u　B

#align(center, image("../figures/ch04_eq09.png", width: 11.84cm))
#note([点 AB 计算:把交点 P 在平三角形上分别正交投影到 A、B 处切平面(AB 位于两平面,但无需知其位置);再按 v:u 插值这些临时点得着色交点 P′;左侧 Bézier 线被复制以强调差异。])
#heading(level: 2)[4.4　分析]
为评估这种廉价近似的表现，我们在平面国（flatland）中绘制了几个侧视图，把二次 Bézier 曲面与清单 4-1 伪代码得到的曲面进行比较，结果见……

第一行给出几个典型情形，两种方法存在明显差异。图 4-8a 中两个曲面相同，因为两个顶点法线都以 45° 角相对几何法线朝外。图 4-8b 为非对称情形，注意 AB 点被移向左侧。可以看到我们的曲面（绿色）相对平坦三角形位移更大，只是近似跟随……的切平面

#fig([图 4-8], [与二次 Bézier 的二维对比：(a) 典型情形，二者等价。(b) 非对称情形，B 处无切线，控制点 AB 超出凸包。(c) 退化……], image("../figures/ch04_fig10.png", width: 11.98cm))
```
（c）二次 Bézier 无法捕捉的情形。（d）凹情形，被代码中的 min() 钳制。（e–h）
```
#note([把 AB 移向几何表面时的行为。])
……两个顶点处的切平面，且位于 Bézier 曲线控制笼的凸包之外。虽然这些对精密应用可能是严重缺点，但对阴影光线原点的简单偏移而言，偏离 Bézier 行为或许可以接受。图 4-8c 为退化情形：两个顶点法线指向同一方向。例如图 4-2 中凸起结构的两侧，一条法线向上插值、一条向下插值，但二者都指向同一方向。此时通过平面求交解 AB 的方法失效，因为两切平面平行，无法构造二次 Bézier。这是一个鲁棒性隐患，尤其当顶点法线并非专为二次面片制作或带有动画时。图 4-8d 为凹情形。由于我们钳掉正的点积，这种情形会计算为平坦表面，而不是向形状内部鼓起。这正是期望行为：不把阴影光线原点推入物体内部。第二行改变 AB 到表面的距离。图 4-8e 与 4-8f 中 AB 远离表面，前者几乎退化，于是二次 Bézier 面片把曲线也推得极远。这未必是我们想要的行为，因为动画可能意外造成如此极端的法线。廉价近似则更贴近几何表面。图 4-8g 与 4-8h 中顶点法线与几何法线的夹角小于 45°，此时情况反过来，廉价曲面比 Bézier 面片离几何更远；但在如此小的偏差下，问题不大。总之，廉价曲面只在顶点处近似相切，并违反相对控制笼的凸包性质。

可能是碰巧使法线呈现如此极端的方向;廉价近似则更接近……

#heading(level: 2)[4.5　讨论与局限]
本章考察的曲面并不严格满足顶点处的相切条件。由于我们只用它偏移阴影光线原点，问题不大：着色本身仍用顶点法线确定光照的上半球。我们已经看到，廉价曲面不遵守 Bézier 面片的控制笼，而是相对 Bézier 曲面在顶点法线变化较小时离表面更远、变化较大时更近。由于插值只是二次的，不会过冲或产生任何振铃伪影。小幅变化下更大的偏移可能导致阴影边界比预期略更抖动。例如图 4-1 蓝色小图上方，阴影边已因投射体与接收体两侧的低细分而显得锯齿；偏移阴影光线原点似乎加剧了该问题。但在前景（橙色小图左侧）可观察到相反现象：阴影边看起来比之前更平滑。我们还看到，曲面偏移对凹物体也有效，不会把阴影光线原点推入物体内部。但处理透明物体时需要特别小心：透射光线可能需要反向施加偏移，即求值前翻转所有顶点法线。图 4-2 的网格采用倒角边界建模，即尖角由额外一圈小多边形构成，以确保边缘看起来锐利。若这类折痕改为使用逐面顶点法线建模，阴影光线原点会在边缘处出现不连续的断点。

注意曲面仍保持封闭，着色仍依赖法线，因此这只会影响阴影。此外，该方法专为顶点法线量身定制；对于多瓣、偏心微面模型（如多峰 LEADR 贴图 \[6\]），仍需调整微面表面模型或修改阴影与遮蔽项。我们只讨论了用于直接光照评估的阴影光线；当材质散射开始时启动间接光也可作类似讨论，此时阴影交界线效应略有不同且更微妙，例如图 4-4 中开启全局光照时球体的下半部分。

#heading(level: 2)[4.6　结论]
我们讨论了 CPU 光线追踪开始进入实时应用时期的一则关于明暗交界线问题的简单廉价附注。该方法实际上类似二次 Bézier 面片，但计算更便宜，并且在为此类面片创建额外控制点会变得不适定的退化情形下也能工作。它只偏移投射阴影光线的着色点，表面本身保持不变。这意味着低多边形网格无需诉诸可能需要重建包围体层次的更重量级细分方法，就能获得平滑阴影。长远看，随着更细的细分对实时光线追踪变得可行，低多边形网格的问题可能会消失；在那之前，这项技术重新有了适用的场景。

#heading(level: 2)[参考文献]
#refentry("[1]", [Appel, A. Some techniques for shading machine renderings of solids. In American Federation of Information Processing Societies, volume 32 of AFIPS Conference Proceedings, pages 37–45, 1968. DOI: 10.1145\/1468075.1468082.])
#refentry("[2]", [Benthin, C. Realtime Ray Tracing on Current CPU Architectures. PhD thesis, Saarland University, Jan. 2006.])
#refentry("[3]", [Chiang, M. J.-Y., Li, Y. K., and Burley, B. Taming the shadow terminator. In ACM SIGGRAPH 2019 Talks, 71:1–71:2, 2019. DOI: 10.1145\/3306307.3328172.])
#refentry("[4]", [Conty Estevez, A., Lecocq, P., and Stein, C. A microfacet-based shadowing function to solve the bump terminator problem. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, chapter 12. Apress, 2019.])
#refentry("[5]", [Deshmukh, P. and Green, B. Predictable and targeted softening of the shadow terminator. In ACM SIGGRAPH 2020 Talks, 6:1–6:2, 2020. DOI: 10.1145\/3388767.3407371.])
#refentry("[6]", [Dupuy, J., Heitz, E., Iehl, J.-C., Poulin, P., Neyret, F., and Ostromoukhov, V. Linear efficient antialiased displacement and reflectance mapping. Transactions on Graphics (Proceedings of SIGGRAPH Asia), 32(6):Article No. 211, 2013. DOI: 10.1145\/2508363.2508422.])
#refentry("[7]", [Hanika, J. Spectral Light Transport Simulation Using a Precision-Based Ray Tracing Architecture. PhD thesis, Ulm University, 2011.])
#refentry("[8]", [Keller, A., Wächter, C., Raab, M., Seibert, D., van Antwerpen, D., Korndörfer, J., and Kettner, L. The iray light transport simulation and rendering system. In ACM SIGGRAPH 2017 Talks, 34:1–34:2, 2017. DOI: 10.1145\/3084363.3085050.])
#refentry("[9]", [Phong, B. T. Illumination for computer generated pictures. Communications of the ACM, 18(6):311–317, June 1975. DOI: 10.1145\/360825.360839.])
#refentry("[10]", [Schüßler, V., Heitz, E., Hanika, J., and Dachsbacher, C. Microfacet-based normal mapping for robust Monte Carlo path tracing. Transactions on Graphics (Proceedings of SIGGRAPH Asia), 36(6):205:1–205:12, Nov. 2017. DOI: 10.1145\/3130800.3130806.])
#refentry("[11]", [Snyder, J. and Barr, A. Ray tracing complex models containing surface tessellations. Computer Graphics, 21(4):119–128, 1987.])
#refentry("[12]", [Van Overveld, C. and Wyvill, B. An algorithm for polygon subdivision based on vertex normals. In Proceedings of Computer Graphics International Conference, pages 3–12, Jan. 1997. DOI: 10.1109\/CGI.1997.601259.])
#refentry("[13]", [Veach, E. Robust Monte Carlo Methods for Light Transport Simulation. PhD thesis, Stanford University, 1998.])
#refentry("[14]", [Vlachos, A., Peters, J., Boyd, C., and Mitchell, J. L. Curved PN triangles. In Proceedings of the 2001 Symposium on Interactive 3D Graphics, pages 159–166, 2001. DOI: 10.1145\/364338.364387.])
#refentry("[15]", [Wald, I. and Slusallek, P. State of the art in interactive ray tracing. In Eurographics 2001—STARs, 2001. DOI: 10.2312\/egst.20011050.])
#refentry("[16]", [Woo, A., Pearce, A., and Ouellette, M. It’s really not a rendering bug, you see … IEEE Computer Graphics and Applications, 16(5):21–26, Sept. 1996. DOI: 10.1109\/38.536271.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
