// 第 23 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(23, [用基于网格的蓄水池渲染多光源])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Jakub Boksansky、Paula Jukarainen、Chris Wyman　NVIDIA
]
#heading(level: 2)[摘要]
高效渲染多光源场景是图形学的长期问题。从全部光源池中采样一个光源用于着色（如使用下一事件估计）并非易事：采样必须计算高效、必须选中对着色点贡献显著的光源，并产生低噪声且引入很少或无偏倚。通常需预处理光源池建立加速采样查询的数据结构，其实现、构建和更新可能很复杂。本章构建一种新采样算法 ReGIR，基于简单均匀网格结构与近期屏幕空间重采样算法 ReSTIR，并将其扩展为在世界空间采样次级光线。

#heading(level: 2)[23.1　引言]
实时光线追踪使我们能在游戏中渲染比以前更真实的图像。近期游戏已实现精确阴影、间接照明与反射。配合合适的降噪器，可用光线追踪渲染多得多的光源照明场景，无需预计算静态光照，并支持动态世界——这是能让光线追踪游戏显著区别于光栅化游戏的有吸引力的目标。此外不必只依赖解析光源，还可用发射几何体照明：用阴影光线而非阴影贴图解析可见性，避免为每个光源准备阴影贴图的性能成本，但引入降噪器过滤结果的开销。尽管阴影光线比阴影贴图灵活得多，被多种不同光源照亮的渲染图像本质上仍有噪声。

#fig([图 23-1], [Amazon Lumberyard Bistro \[1\]，含 65,535 个发射三角形，用我们的 ReGIR 方法与 Falcor \[2\] 路径追踪器渲染并降噪。], image("../figures/ch23_fig01.png", width: 11.98cm))
本章聚焦如何选择最佳光源进行着色，以减少噪声并保证结果一致。

#heading(level: 2)[23.2　问题陈述]
虚拟场景中通常有多个光源同时照亮每个点（例如图 23-1）。当场景有数百或数千光源时，识别真正有贡献者很困难：不求值所有光源的双向反射分布函数（BRDF）与可见性，任何一个都可能是候选。不考虑可见性而随机选光源会得到噪声图像，因为被遮挡或远处光源与附近可见光源被采样概率相同。重要性采样可改善结果（伪代码见图 23-2），它按贡献调整光源选择概率，更频繁选择贡献高的光源。理想情况下该概率基于完整 BRDF 与可见性测试，能给出极佳样本，但求值代价高（和使用所有光源着色一样昂贵）。跳过昂贵可见性测试、只评估几何项（余弦项与基于距离的衰减）即可获良好结果：这能迅速剔除背向光源及暗淡或远处光源。美术师也可据此设计场景，使用受限发射轮廓的光源（如聚光灯）便于快速剔除。由于典型距离衰减永不归零，把衰减函数改为快速归零有助于限制光源范围并提升性能。重要性采样可通过更频繁选择高贡献光源降低噪声，但基本实现仍需评估所有光源的概率以决定采样谁。

#fig([图 23-2], [在点 p 取选定数量光源样本的重要性采样循环。], image("../figures/ch23_fig02.png", width: 11.98cm))
#align(center, image("../figures/ch23_eq03.png", width: 11.23cm))
#note([从光源池随机选择并设 pdfLight=1\/LIGHTS\_COUNT。])

#heading(level: 3)[23.2.1　重采样重要性采样]
为降低该成本，我们使用重采样重要性采样（RIS）\[5\]——一种对难以解析采样的分布进行数值采样的强大技术。RIS 分两步：先用易求值的源概率密度函数（PDF）（如均匀分布）从全部 N 个样本池中选 M 个候选；再按更昂贵的目标 PDF 从该 M 元子集重采样。目标 PDF 可以是前述理想分布，也可混合 BRDF、可见性、几何与光源贡献。注意目标 PDF 只对 M 个样本求值，远少于 N。重采样可用第 22 章的加权蓄水池采样（WRS）高效实现，图 23-3 作了概括。重采样是近期 ReSTIR（蓄水池时空重要性重采样）算法 \[3\] 的关键构件，后者无需维护复杂数据结构即可渲染多光源场景。ReSTIR 为每像素维护一个光源样本子集（称蓄水池）：先以低成本方式采样光源，再用重采样在空间与时间上复用邻近样本；还通过把已有蓄水池合并为新蓄水池来持续改善每像素的蓄水池。

#fig([图 23-3], [用加权蓄水池采样光源的基本 RIS。], image("../figures/ch23_fig04.png", width: 11.98cm))
#note([着色时重要性采样中的逆 PDF;蓄水池结构存所选样本及其构建元数据(23.2.2);LightSample 仅按索引引用采样光源。])

#heading(level: 3)[23.2.2　蓄水池]
Bitterli 等人 \[3\] 定义的蓄水池是一种数据结构，保存从更大集合中选出的一个或多个样本（我们的实现使用单光源样本蓄水池），还存储其构造元数据：构造时评估的候选数 M、总权重及所选样本的目标 PDF……

#fig([图 23-4], [把两个蓄水池合并为一个的过程。], image("../figures/ch23_fig05.png", width: 12.47cm))
……（伪代码见图 23-3）。这些数据用于无偏采样。构造蓄水池有多种方式，首先介绍基于 RIS 的：蓄水池是保存更大集合子集的结构，RIS 是产生该子集的算法；蓄水池元数据是重采样过程的副产品——候选数 M、总权重、所选样本目标 PDF 都在图 23-3 的 RIS 代码中使用，可直接存入蓄水池。另一种方式是按图 23-4 把多个蓄水池合并为一个。这是 ReSTIR 的关键构件，也是强大工具：可用 RIS 并行构建大量独立蓄水池，再合并得到更高质量的样本集。原始 ReSTIR 在屏幕空间工作，即对屏幕像素采样光源，只适用于主光线；我们的方法把 ReSTIR 思想改造到世界空间：不按像素维护蓄水池，而是建立粗糙世界空间网格并维护……

#fig([图 23-5], [网格单元示意,每单元存储光源样本蓄水池。], image("../figures/ch23_fig06.png", width: 11.98cm))
#heading(level: 2)[图 23-5　网格单元示意，每个单元存储光源样本蓄水池。]
23.3　基于网格的蓄水池

#heading(level: 3)[23.3.1　为网格选择光源样本]
第一步从全部光源池中均匀采样（常数时间操作），再按基于网格单元位置处光强（按距离平方衰减）的目标概率重采样。必须把光源距离钳制到单元边界，否则单元内的光源会被错误地优先选择。任何抽样方法都可用于选初始候选，如第 21 章的别名法；本方法适用于任何光源类型，因为第一步只评估光强，第二步评估 BRDF。

#heading(level: 3)[23.3.2　为着色采样光源]
每个网格单元中选出的样本可视为 RIS 创建的单光源蓄水池池（图 23-5），可合并为单蓄水池用于着色。但穷举遍历所有蓄水池在每单元蓄水池很多时（默认 512）性能差，且仍需再次重采样以考虑 BRDF。为解决两者，我们再次使用图 23-3 的重采样过程，在合并蓄水池的同时按 BRDF 重采样；计算 RIS 目标 PDF 时 BRDF 还乘以着色点处的光强。蓄水池合并从多个蓄水池中选出一个最佳光源，而重采样高效实现该合并，无需遍历所有输入蓄水池。此时重采样目标概率设为给定着色点的部分 BRDF，源池是要合并的蓄水池集合，源 PDF 更复杂，见 23.4.2 节。注意第一步与第二步解耦，不依赖屏幕分辨率、世界复杂度或光源数：网格单元池建好后可从中抽取任意多光源，也可为场景任意区域建立光源池（见 23.4.1 节）。以上是算法高层描述，下一节给出重要实现细节。

穷举在每网格单元蓄水池数量很大时性能差。

#heading(level: 2)[23.4　实现]
#heading(level: 3)[23.4.1　网格构建]
构建网格须先确定网格尺寸及每单元存储多少光源样本。每个网格单元有多个蓄水池，称为光源槽（light slot），每槽存一个光源样本。参数可经实验确定，可能随场景光源数、场景范围、可见范围与目标性能变化。默认分配 16³ 单元格，共 4096 个；每单元默认 512 个光源槽，但依场景光照复杂度，64 到 1024 之间效果良好。由于虚拟世界通常扁平，沿竖轴分配较少单元往往更明智。用这些参数可分配所需大小的 GPU 缓冲。每个光源用 Reservoir 结构表示，除 totalWeight 外所有字段可用 16 位精度数以降低内存需求。作为优化，无须显式存储已见候选数 M——它只用于归一化 totalWeight，可预先计算；这也防止 M 随已见样本数增长而趋于无穷。经这些优化，默认设置内存需求仅 16 MB。

#fig([图 23-6], [左:汉堡餐厅场景;右:世界空间网格单元示意。], image("../figures/ch23_fig07.png", width: 11.98cm))

#heading(level: 2)[网格定位]
网格在场景中如何放置主要取决于渲染内容。最简单方法是拉伸网格使其跨越全部几何体（如图 23-6），对已知大小的较小场景效果良好；但许多游戏具有动态加载内容的开放世界，场景大小不断变化。对此推荐两种方法之一：可使用滚动 clipmap，使各网格单元看似固定原地，其位置由以相机为中心的 clipmap 窗口给出；此时须确定网格范围（或单元大小），该范围外的光源采样不可用。另一种方法是用哈希映射确定各单元位置的稀疏网格；此时把世界空间任意点映射到假想无限均匀网格中的单元：

```
     return int3(worldCoords / gridCellSize);
```
一旦尝试从给定坐标的网格单元采样，就把这些坐标按哈希确定的位置存入映射（须解决冲突）。构建网格时，先……

#fig([图 23-7], [网格构建:RIS 选若干候选并按……], image("../figures/ch23_fig08.png", width: 11.98cm))
……读取映射以确定世界空间中哪些单元被使用，把它们映回世界空间，并只为它们创建蓄水池。

#heading(level: 2)[构建单元蓄水池]
为用光源样本填充网格，对网格中每个条目（光源槽）应用 RIS 算法（图 23-3）。每单元含多个光源槽，即多次运行 RIS 得到的多个样本；由于各槽样本独立选择，甚至同单元也可并行，网格构建非常快。该过程先把线程 ID 映射到对应网格单元（图 23-7），再把单元位置映射到世界空间：

```
    // Calculate the grid cell coordinates.
    int gridCellLinearIndex = threadID / gGridLightsPerCell;
    int3 cellCenterCoords = linearToCoords3D(gridCellLinearIndex);

    // Calculate the grid cell center in world coordinates.
    float3 gridCellCenter = mapGridToWorld(cellCenterCoords);

    // Select a light to be stored in evaluated light slot.
    Reservoir lightSlotReservoir = sampleLightRIS(gridCellCenter);
```
默认初始 RIS 候选数 M 为 8；增加它会很快遇到收益递减。如 23.3.1 节所述，#h(0pt, weak: true);sampleLightUsingRIS#h(0pt, weak: true); 中的目标 PDF 只依赖光源在网格中心处的强度，并注意钳制以保证单元内光源概率相同：

如 23.3.1 节,#h(0pt, weak: true);sampleLightUsingRIS#h(0pt, weak: true); 中的目标 PDF 只依赖光源强度……

```
  float3 lightVector = candidate.position - gridCellCenter;
  float lightDistanceSquared = max(gMinDistanceSquared , dot(lightVector ,
      lightVector));
  float sourcePdf = <Source PDF as described, e.g., uniform sampling >;
  float targetPdf = sample.intensity / lightDistanceSquared;
```
此代码假定所有光源采用典型基于距离的衰减（强度按距离平方衰减），但可支持任何类型光源；最显著的是太阳方向光在场景各处强度相同。为确保每个蓄水池纳入的候选运行计数 M 不趋于无穷，存入网格前先归一化，这也允许从蓄水池中移除 M（此时恒为 1）：

```
  lightSlotReservoir.totalWeight = lightSlotReservoir.totalWeight /
      lightSlotReservoir.M;
  lightSlotReservoir.M = 1;
```
注意用此过程，光源可能进入任何它具有非零贡献概率的网格单元。因此我们的网格不是空间细分结构，而是存储样本及其概率的数据结构。最后一项重要优化是只更新被使用的单元：覆盖空空间的单元不会用于着色，可跳过填充。我们实现缓存，每单元记录最近访问的帧号，由采样例程缓存。逐帧构建时先检查每个单元最近是否访问（如最近 8 帧），只更新活跃单元。时间复用：上述构建每帧重复，从头重建网格；但可用前几帧的光源蓄水池，通过 23.3.2 节合并过程持续改善最近帧网格，这是原始 ReSTIR \[3\] 也采用的重要技术，可获得稳定得多的结果。

为处理时间复用，还保留前几帧网格（默认 8 个）。构建时按前述计算每蓄水池，但存入前先把它与之前帧对应同一光源槽的蓄水池合并（图 23-4）：

```
```
由于好样本权重更高，很可能会反复复用它们直到找到更好样本，这有助于持续改善样本。

#heading(level: 2)[动态光源]
本方法开箱即支持动态光源。我们有意在蓄水池结构中用光源 ID 引用被采样光源：这需要间接访问光源属性，但确保每次使用光源时都用其当前属性着色。不过时间复用时若光源变化而权重未变会有问题，光源显著变化可引入过多噪声。权宜方案是禁止动态光源参与时间复用，使其被新样本替换；另一种更昂贵的方案是在网格构建期间重新加权动态光源。

#heading(level: 3)[23.4.2　从网格采样]
采样光源时，先找到着色点对应的网格单元（图 23-8）。为减少最近邻查找伪影（可见单元边界），先用与单元大小成正比的偏移随机化查找，实质是随机三线性过滤，按与查找点距离成比例采样相邻单元：

```
    // Jitter hit point position within the size of grid cell.
    float3 gridLoadPosition = pointPosition+(float3(rand(), rand(), rand()) *
       2.0f - 1.0f) * gHalfGridCellSize;

```
#fig([图 23-8], [从网格采样:先选像素邻域内单元,再……], image("../figures/ch23_fig09.png", width: 11.98cm))
```
  // Figure out which grid cell to sample from (gridCellStartIndex) based on
      the jittered hit position.
  int3 gridCellCoords = mapWorldToGrid(gridLoadPosition);
  uint gridCellIndex = coords3DToLinear(gridCellCoords);
  uint gridCellStartIndex = gridCellIndex * gGridLightsPerCell;
```
这得到 #h(0pt, weak: true);gridCellStartIndex#h(0pt, weak: true);，即网格单元样本池在网格缓冲中的起始位置。接着如 23.3.2 节所述，再次应用 RIS 把池中蓄水池合并为最终着色光源样本，并按目标 PDF（基于着色点 BRDF）重采样。这里 RIS 直接从所选网格单元的蓄水池抽取源样本：

```
  float sourcePdf = candidate.sampleTargetPdf / reservoirAverageWeight;
  float targetPdf = PartialBrdf(candidate, shadedPoint);
```
源概率按第一次 RIS（网格构建）中候选的目标 PDF 除以该网格单元所有蓄水池（光源槽）的平均权重计算。这是 RIS 的迭代应用，类似原 ReSTIR 文章 \[3\] 的方法。该平均值可能被多次使用，因此我们在单独通道中为每单元预先计算。PartialBrdf 取决于渲染器特定 BRDF 与光源参数，若代价合理也可用完整 BRDF。最后可用光源样本与 RIS 权重为像素着色：

```
  Reservoir risReservoir = sampleLightUsingRIS(shadedPoint);
  float lightSampleWeight = (risReservoir.totalWeight / M) / risReservoir.
      sampleTargetPdf;
  LightSample light = loadLight(risReservoir.lightSample);
  return light.intensity * Brdf(light, shadedPoint) * lightSampleWeight;
```
#fig([图 23-9], [使用朴素均匀采样（左）与 ReGIR（中）渲染的单帧结果，以及 Burger Restaurant 场景的累积结果（右）。注意我们的方法在左上角光源附近的采样显著更好。], image("../figures/ch23_fig10.png", width: 11.98cm))
#fig([图 23-10], [朴素均匀采样(左上)与仅用 16 个候选的 RIS 比较。], image("../figures/ch23_fig11.png", width: 11.98cm))
#heading(level: 2)[23.5　结果]
我们在 Falcor 渲染框架 \[2\] 中实现并评估 ReGIR。与朴素均匀采样和基础 RIS 相比，我们以约 1.5 ms 的小幅逐帧性能成本（默认设置）获得更优结果（图 23-9、23-10）。性能在 RTX 3090、1920 × 1080 下测量，

在多数测试场景中相近。其中约 0.3 ms 用于构建网格，其余来自从网格选光源用于着色，取决于分辨率和访问网格的次级光线数。性能主要取决于网格中存储的光源样本数及场景复杂度决定的非空单元数；视觉质量取决于每单元能承受的光源样本数与单元世界空间大小。较小单元可改善质量但会限制网格范围。我们展示的是主光线结果；但其预期用途是着色次级光线与场景任意点，而屏幕空间 ReSTIR 通常对主光线命中质量更好。方法的轻微偏倚源于网格离散性与每单元样本数有限，时间复用也会贡献偏倚。实时应用中这应不构成大问题，因为我们认为高性能更可取，且降噪器应能抹平残余伪影。

#heading(level: 2)[23.6　结论]
本章提出新的多光源采样算法 ReGIR，可用于主光线与次级光线的实时光线追踪。由于使用简单数据结构，较易在游戏引擎中实现且性能高，尽管更昂贵的其他方法在更低噪声方面可给出更优结果。使用专门降噪器时，只要输入噪声足够低以在降噪后产生锐利稳定结果，更高性能可能是更重要的收益。由于世界空间方法粒度比屏幕空间 ReSTIR 更粗，除光源很少的场景外不太适合着色主光线命中；但它能着色次级命中，结合两种方法可能是使用 ReSTIR 的首选方式。ReGIR 还可与动态漫反射全局光照（DDGI）\[4\] 等全局光照计算方法或路径追踪器结合。

#heading(level: 2)[参考文献]
#refentry("[1]", [Amazon Lumberyard. Amazon Lumberyard Bistro. Open Research Content Archive (ORCA), http:\/\/developer.nvidia.com\/orca\/amazon-lumberyard-bistro, 2017.])
#refentry("[2]", [Benty, N., Yao, K.-H., Clarberg, P., Chen, L., Kallweit, S., Foley, T., Oakes, M., Lavelle, C., and Wyman, C. The Falcor real-time rendering framework. https:\/\/github.com\/NVIDIAGameWorks\/Falcor, 2020. Accessed August 2020.])
#refentry("[3]", [Bitterli, B., Wyman, C., Pharr, M., Shirley, P., Lefohn, A., and Jarosz, W. Spatiotemporal reservoir resampling for real-time ray tracing with dynamic direct lighting. ACM Transactions on Graphics (Proceedings of SIGGRAPH), 39(4):148:1–148:17, July 2020. DOI: 10\/gg8xc7.])
#refentry("[4]", [Majercik, Z., Guertin, J.-P., Nowrouzezahrai, D., and McGuire, M. Dynamic diffuse global illumination with ray-traced irradiance fields. Journal of Computer Graphics Techniques (JCGT), 8(2):1–30, 2019. http:\/\/jcgt.org\/published\/0008\/02\/01\/.])
#refentry("[5]", [Talbot, J., Cline, D., and Egbert, P. Importance resampling for global illumination. In Eurographics Symposium on Rendering (2005), pages 139–146, 2005. DOI: 10.2312\/EGWR\/EGSR05\/139-146.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
