// 第 25 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(25, [更高时间可靠性的运动向量以更好利用时间信息])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Zheng Zeng（山东大学）、Shiqiu Liu（NVIDIA）、Jinglei Yang（加州大学圣芭芭拉分校）、Lu Wang（山东大学）、Ling-Qi Yan（加州大学圣芭芭拉分校）
]
#heading(level: 2)[摘要]
我们提出时间可靠的运动向量，旨在更深入探索时间相干性，尤其针对通常被认为困难的阴影、光泽反射与遮挡应用。我们展示时间可靠运动向量比当前传统运动向量产生显著更鲁棒的时间结果，同时引入可忽略的开销。

#heading(level: 2)[25.1　引言]
最先进的重建方法 \[2, 9, 7, 10\] 都依赖时间滤波。尽管被证明强大，鲁棒的时间复用一直很有挑战，因为运动向量有时无效：例如背景中的静态位置在上一帧可能被运动物体遮挡，此时当前处不存在运动向量；阴影与反射等效果的运动向量也可能错误，例如静态阴影接收体运动向量总为零长度，但投到其上的阴影可能随光源任意移动。此时若得不到正确运动向量仍应用时间滤波，就会出现鬼影伪影（着色随时间不合理地泄漏或滞后）。虽可用智能启发式 \[10\] 检测时间失效，但这些情况下的时间信息仍会被简单拒绝。我们认为信息可更好利用。本章……

……介绍针对不同效果的不同类型运动向量，使看似不可用的时间信息重新可用：；用于运动阴影的阴影运动向量；；用于光泽反射的随机光泽反射运动向量；；用于遮挡的对偶运动向量。

#heading(level: 2)[25.2　背景]
本节简述传统运动向量计算及其在时间滤波中的用法。给定连续两帧 i–1（前）与 i（当前），反投影思想是为每个被主光线相交的像素 Xi 找到其世界空间着色点 Si 在上一帧中位于何处 Xi–1。由于已知整个渲染过程，可准确计算反投影：先把 Xi 投影回第 i 帧世界坐标，再按几何运动变换回第 i–1 帧，最后把变换后的第 i–1 帧世界坐标投影回图像空间得 Xi–1。记每帧 P = Mv Mmvp（视口矩阵 Mv 乘模型-视图-投影矩阵 Mmvp），T 为帧间几何变换，则反投影为 $"Xi"–1 = "Pi"–1 T ⁻¹ P ⁻¹_i "Xi"$，　(25.1)　下标表示不同帧。由式 25.1，运动向量 m(Xi) = Xi–1 – Xi 定义为反投影像素与当前像素在图像空间的差。下面伪代码展示传统运动向量计算：

```
  calcTradMotionVector(uint2 pixelIndex , float4 hitPos, uint hitMeshID){
     // For each pixel X_i (in image space) ...
     float2 X = pixelIndex + float2(0.5f, 0.5f);
     // ... find its world-space shading point S_i.
     float4 S = hitPos;
     // Then, transform S_i back to the previous frame to get S_(i-1).
     // The custom function getT(...) returns the geometry transformation for
         a given mesh, and inverse(...) inverts a 4x4 matrix.
     float4x4 invT = inverse(getT(hitMeshID));
     float4 prevS = mul(S, invT)
     // Finally, project it to screen space to get X_(i-1).
     // The custom function toScreen(...) projects a given world-space point
         to screen space to get corresponding the image-space pixel.
```
```
       float2 prevX = toScreen(prevS);
       // Return traditional motion vector.
       return prevX - X;
    }
```
每个像素 Xi 的运动向量随渲染过程一并计算，几乎无性能开销。有了运动向量，时间滤波变得直接：实践中是在当前与上一像素值之间线性混合：$c ̄_i("Xi") = α · c ̃_i("Xi") + (1 – α) · c ̄_(i –1)("Xi"–1)$，　(25.2)　其中 c 为像素值，先逐帧空间滤波得 c̃，再与上一对应像素值 $c ̄_(i –1)$ 混合；α 为 0 到 1 间决定信任多少时间信息的因子，实践中通常 0.1–0.2，表明对前帧高度依赖。时间滤波随帧数累积产生更干净结果，因此 c̄ 表示噪声较少、c̃ 表示噪声较多。由式 25.2 可见每帧贡献随时间指数衰减，故若运动向量不能准确表示相邻帧对应，就会出现鬼影。多种方法缓解时间失效：Salvi \[8\] 把上一像素值 $c ̄_(i –1)("Xi"–1)$ 钳制到当前像素邻域，抑制鬼影并更快收敛到当前帧；时空方差引导滤波（SVGF）\[9\] 通过同时考虑空间与时间方差来更好空间滤波得到 $c ̃_i("Xi")$；自适应 SVGF（A-SVGF）\[10\] 检测快速时间变化以调整 α，更多或更少依赖空间滤波，用鬼影换取噪声。

#heading(level: 2)[25.3　时间可靠运动向量]
本节介绍时间可靠运动向量，聚焦三种常见时间失效情形：阴影、光泽反射与遮挡。与以往方法不同，我们意图更好利用先前信息，即找到更可靠的 $c ̄_(i –1)("Xi"–1)$，使后续仅需最少特殊处理。我们的洞见是：对阴影与光泽反射，我们想在上一帧追踪的不是像素中的几何体，而是阴影与反射虚像的位置；对遮挡，背景中先前被遮挡的区域在背景中寻找对应比在遮挡物上更容易。引入相应运动向量后，与最先进方法比较并报告计算成本。

#fig([图 25-1], [(a) 阴影运动向量计算;(b) 非平面阴影接收体问题。], image("../figures/ch25_fig01.svg", width: 11.98cm))
25.3.1　阴影

#heading(level: 3)[25.3.1　阴影]
受百分比渐近软阴影（PCSS）\[4\] 启发（其根据平均遮挡物深度与光源大小估计阴影尺寸），我们提出通过随时间跟踪遮挡物与光源位置来跟踪阴影运动。图 25-1a 说明方案，聚焦连续两帧 i–1 与 i：每像素向光源随机位置射一条阴影光线。对处于阴影中的像素 Xi（图像空间），我们确切知道其着色点 Si、遮挡物位置 Bi 与光源采样位置 Li（均世界空间）；由于遮挡物与光源采样位置关联特定物体，我们知道它们两帧间变换矩阵，从而可找到第 i–1 帧的世界空间位置 Bi–1 与 Li–1。若阴影接收体 Si 附近几何是局部平面，可求上一帧该平面与连接 Li–1、Bi–1 直线的交点 Si–1，再投影到屏幕空间。这样投影像素 $X^V_(i –1)$ 就是从 Xi 跟踪到的阴影位置：$X^V_(i –1) = "Pi"–1 "intersect"[T ⁻¹ "Li" → T ⁻¹ "Bi"; T ⁻¹ "plane"("Si")]$，　(25.3)　其中帧间变换 T 对光源采样、遮挡物与着色点可不同。式 25.3 表明阴影运动向量为 $"mV"("Xi") = X^V_(i –1) – "Xi"$。计算伪代码如下：

帧间变换 T 对光源样本、遮挡物与着色点可不同……

```
（代码清单）
```
使用阴影运动向量时，略微修改式 25.2：在时间混合后加入轻量清理滤波（至多 9×9）。这是因为 mV(Xi) 可能因对光源随机采样而有噪声，获取的 $V ̄_(i –1)("Xi"–1)$ 也可能有噪声，尽管上一帧 $V ̄_(i –1)$ 本身平滑。同一清理滤波用于光泽反射与遮挡。对当前帧 i 的噪声阴影做空间滤波可参考 Liu 等人 \[6\] 精确计算滤波尺寸；但注意基于前述计算，当前帧中只有处于阴影的像素关联我们的阴影运动向量。为兼顾高效滤波性能与干净阴影边界，我们概念上把阴影滤波视为对每个阴影内像素的可见性及其他关联属性做 splatting。讨论：非平面阴影接收体——我们唯一的假设是计算时每个着色点处几何局部平坦；但如图 25-1b 所示，反投影到第 i–1 帧后，像素 $X^V_(i –1)$ 的着色点 $S^V_(i –1)$ 可能不在由 Si 及其法线 n(Si) 定义的虚拟接收平面上（若接收体随时间运动则逆变换，简化省略）。两着色点可能法线不同，甚至在不同物体上，此时阴影运动向量似乎不能再用。为处理非平面接收体问题，引入简单有效的衰减启发式来度量“非平面性”：算出 $X^V_(i –1)$ 后，度量虚拟接收平面法线 n(Si) 与方向 $"Si" → S^V_(i –1)$ 的夹角 θ。关键观察是只有 θ 接近 90° 时才完全依赖阴影运动向量，否则应更多信任空间滤波结果；因此用 θ 调整 α，在式 25.2 中替换为 αV = 1 – G(θ – π\/2; 0, 0.1·(1 – α))，　(25.4)　其中 G(x; µ, σ) 为峰值归一化为 1、中心 µ、标准差 σ 的高斯函数。最终获得高质量、无滞后阴影，过程如下：

当前帧的关联阴影运动向量;为处理该问题并……

```
（代码清单）
```
#fig([图 25-2], [栅栏场景：前方是快速移动的栅栏，后方是面光源。我们的阴影运动向量能产生紧贴栅栏的阴影。], image("../figures/ch25_fig02.png", width: 11.98cm))
```
（代码清单）
```
我们与用传统运动向量（带\/不带 TAA \[8\] 邻域钳制）的结果比较。钳制方法代表强制使用时间信息的一类思路；也与平衡时空信息的 SVGF 与 A-SVGF 比较，这两类都不以更好利用时间信息为目标。图 25-2 栅栏场景示例表明，阴影运动向量产生紧贴栅栏的阴影；传统运动向量产生显著鬼影，因为此处它们总为零。钳制减少滞后但噪声大得多；SVGF 激进滤波导致过度模糊；A-SVGF 丢弃时间信息，导致类似双边滤波“涂抹”伪影的色块，并留下视频中易观察的低频噪声。

#heading(level: 3)[25.3.2　光泽反射]
与跟踪阴影类似，也可跟踪光泽反射运动。洞见是：无论用镜面方向还是采样方向，都需找到次级命中点 Hi 在上一帧的对应像素。但由于光泽 BRDF 建模非 delta 分布，多个像素可能反射到同一命中点，在屏幕空间形成有限区域，表明上一帧有多个像素对应当前 Xi。我们的随机光泽运动向量每次找一个。鉴于光泽 BRDF 瓣中心通常最强，总有有效起点：先假设光泽 BRDF 退化为纯镜面，可类似 Zimmer 等人 \[12\] 立即找到对应点 $"SC"_(i –1)$；然后随着光泽瓣展开，$"SC"_(i –1)$ 周围出现一个区域，其中所有点都能反射到同一命中点 $H_(i –1)$。该区域可通过从 $H_(i –1)$ 的虚像向 $"SC"_(i –1)$ 追踪光泽瓣（粗糙度与 $"SC"_(i –1)$ 相同）近似。图 25-3 说明如何找上一帧一个对应像素 $X^R_(i –1)$：从着色点 Si 的重要性采样次级光线及世界空间次级命中点 Hi 出发，把 Hi 按世界空间变换到上一帧 i–1，求其镜面反射像，再投影到屏幕空间，从屏幕空间重新获取世界空间 $"SC"_(i –1)$；类似阴影情形，假定 $"SC"_(i –1)$ 周围局部平坦的虚拟平面，求该平面与从 $H_(i –1)$ 像向 $"SC"_(i –1)$ 追踪的光泽瓣的相交区域。实践中无须追踪锥，只假定光泽瓣在方向上是高斯，相交区域在位置及图像空间也是高斯，可通过跟踪长短轴端点高效近似。在此区域内，随机光泽运动向量按 $X^R_(i –1) = "sample"("Pi"–1 "mirror"[T ⁻¹ "Hi", T ⁻¹ "plane"("Si")], Σ)$ 随机找到 Xi 的对应，　(25.5)　其中 sample(µ, Σ) 按中心 µ、协方差 Σ 对高斯重要性采样，T 在不同位置代表不同变换。伪代码如下：

#fig([图 25-3], [随机光泽反射运动向量计算：对重要性采样的次级光线，反投影其命中点在上一帧的虚像。], image("../figures/ch25_fig03.svg", width: 11.98cm))
位置。随机光泽运动向量伪代码……

```
（代码清单）
```
#fig([图 25-4], [太阳神庙场景，相机快速移动。随机光泽反射运动向量能产生准确反射，而传统运动向量产生显著鬼影。], image("../figures/ch25_fig04.png", width: 11.98cm))
```
```
随机光泽反射运动向量的用法类似阴影运动向量，也存在“天然层次”：粗糙度高时运动向量更有噪声，但时间滤波结果会以更激进方式空间清理。图 25-4 太阳神庙场景含各种物体的光泽反射，我们比较四种方法：(1) 传统反射体运动向量、不对前像素钳制；(2) 传统运动向量加钳制；(3) 传统运动向量加 A-SVGF 的时间分量（时间梯度法）；(4) 镜面反射光线命中点的运动向量加钳制。所有比较中空间滤波用 \[6\] 的方法作为降噪管线空间分量。比较表明：我们的光泽反射运动向量不引入鬼影；传统运动向量朴素滤波产生显著鬼影，钳制缓解滞后但引入严重不连续伪影；镜面运动向量多数区域看似合理，但反射物体边缘仍有不连续伪影；A-SVGF 总产生噪声结果，因为时间梯度变化太快，多数时候只用有噪声的当前帧。我们的方法最接近真实结果（无 firefly 去除的光线追踪，因此总看起来更亮）。

#fig([图 25-5], [(a) 遮挡对偶运动向量计算及与传统运动向量对比；(b) 直接用对偶运动向量复用颜色时产生的重复图案。], image("../figures/ch25_fig05.svg", width: 11.98cm))
主要只用含噪当前帧;我们的方法最接近真值……

#heading(level: 3)[25.3.3　遮挡]
与阴影和光泽反射不同，遮挡发生时理论上从先前被遮挡区域出现的像素 Xi 没有时间对应 $X^O_(i –1)$：这些像素的反投影运动向量总落在遮挡物上，前像素值不易利用。为缓解，我们从 TAA 中 Salvi \[8\] 的钳制技术出发。洞见是：若 $X^O_(i –1)$ 处颜色值更接近 Xi 处值，钳制方法的问题能更好解决；且相近颜色值常出现在同一物体上。受 Bowles 等人 \[1\] 启发，我们为新出现区域提出新运动向量，在上一帧找相似对应：参考相对运动，如图 25-5a，传统运动向量给出 Xi → Y 对应但难以利用；我们的方法继续用遮挡物运动跟踪 Y → Z 从上一帧到当前帧，再根据 Xi 与 Z 的相对位置找上一帧位置 $X^O_(i –1)$。该过程可简单表示为 $X^O_(i –1) = Y + ("Xi" – Z)$，　(25.6)　其中 $Y = "Pi"–1 T ⁻¹("Xi") P ⁻¹_i "Xi"$，$Z = "Pi" T(Y) P ⁻¹_(i –1) Y$。式 25.6 表明先反投影再前向投影，实质用了两个运动向量，故称遮挡对偶运动向量。这样可找到颜色值远比钳制接近 Xi 的对应 $X^O_(i –1)$；由于用两帧的 P 跟踪 Xi，可同时支持相机与物体运动。伪代码如下：

帧;可简单表示为 $X_(O,i −1)=Y+(X_(i − Z))(25.6),$其中 $Y=P_(i −1)T ⁻¹(X_(i))P_(i −1)……$

```
（代码清单）
```
注意由于分别处理阴影与光泽反射效果，且着色部分已可在无噪声方式下合理近似（如用线性变换余弦 LTC \[5\]），对偶运动向量只需用于间接光照；光泽间接光照已由光泽反射运动向量优雅解决，故现在只需关注漫反射材质。讨论：复用颜色还是入射辐射亮度——如图 25-5b，像 Bowles 等人 \[1\] 那样直接复用颜色值并使用对偶运动向量，会出现明显重复图案，因为本质上是复制粘贴图像内容；当 Si 与 $S^O_(i-1)$ 法线不同时尤其成问题，去纹理（解调）也无济于事，因为法线不同时着色结果强度可显著不同。为解决该问题，我们提出时间复用入射辐射亮度而非着色结果：对漫反射间接光照应用，记录每像素二维间接入射辐射亮度（图 25-6a）。若记录了 Si 与 $S^O_(i-1)$ 各自半球上的入射辐射亮度，则两半球重叠区域（绿色）内所有方向都可时间复用，非重叠部分（黄色）只保留第 i 帧空间内容；两部分辐射亮度再用于重新照亮着色点 Xi，获得准确的时间累积着色结果。存储与混合入射辐射亮度参考体素锥追踪 \[3\] 的表示：把半球分成六个等立体角 π\/3、略微重叠、指向不同方向的锥，假定每锥内辐射亮度恒定。空间或时间滤波时不对着色结果平均，而是对每个锥单独滤波，用每对锥的重叠立体角作为滤波权重（图 25-6b）。最终漫反射间接光照结果干净得多。

#fig([图 25-6], [(a) 部分时间复用方案：只有重叠立体角内相同方向时间共享相干辐射亮度。(b) 用半球上六个略微重叠的锥近似存储入射辐射亮度。], image("../figures/ch25_fig06.svg", width: 11.98cm))

#fig([图 25-7], [PICA 场景，物体从左向右移动。], image("../figures/ch25_fig07.png", width: 11.98cm))
在图 25-7 移动物体的 PICA 场景中展示遮挡运动向量的有效性：只显示间接光照，强度放大十倍以便观察。前景物体边界周围会出现新的未遮挡区域；这些区域若用传统运动向量，时间信息会被简单拒绝，因此 SVGF 仍产生大量过度模糊，A-SVGF 再次出现空间涂抹并丢失时间稳定性；钳制方法试图使用遮挡物像素值，但遮挡情形前景与背景像素值通常差异巨大，仍会引入鬼影。

#heading(level: 2)[25.4　性能]
图 25-8 给出用我们的运动向量对各效果单独降噪各步骤的平均计算成本，由在 NVIDIA TITAN RTX 上以 1920 × 1080 渲染 500 帧估计。与 SVGF（传统运动向量）相比，能以类似成本降噪不同效果，约每帧 3.11 ms。如 25.3 节简单计算所预期，实践中替换为我们的运动向量仅增加可忽略成本（总小于 0.23 ms）。此外，我们实现阴影与光泽反射降噪已比 SVGF 快得多，因为空间滤波更简单、层级\/通道更少。最后，降噪间接光照时引入锥存储与滤波入射辐射亮度会增加成本：相比复用颜色，典型每帧降噪成本增加约 1.5 ms。

#fig([图 25-8], [方法运行时间分解。], image("../figures/ch25_fig08.svg", width: 11.98cm))

#heading(level: 2)[25.5　结论]
本章提出多种运动向量，以更好利用实时光线追踪中的时间信息：可跟踪阴影与光泽反射运动，并为先前被遮挡区域找到相似区域进行混合；证明时间可靠性优于传统运动向量，相比最先进方法给出更干净结果且性能开销可忽略。实现细节、比较与局限见论文 \[11\] 及配套视频。

#heading(level: 2)[参考文献]
#refentry("[1]", [Bowles, H., Mitchell, K., Sumner, R. W., Moore, J., and Gross, M. Iterative image warping. Computer Graphics Forum, 31(2pt1):237–246, 2012. DOI: 10.1111\/j.1467-8659.2012.03002.x.])
#refentry("[2]", [Chaitanya, C. R. A., Kaplanyan, A. S., Schied, C., Salvi, M., Lefohn, A., Nowrouzezahrai, D., and Aila, T. Interactive reconstruction of Monte Carlo image sequences using a recurrent denoising autoencoder. ACM Transactions on Graphics, 36(4):98:1–98:12, 2017. DOI: 10.1145\/3072959.3073601.])
#refentry("[3]", [Crassin, C., Neyret, F., Sainz, M., Green, S., and Eisemann, E. Interactive indirect illumination using voxel cone tracing. Computer Graphics Forum, 30(7):1921–1930, 2011. DOI: 10.1111\/j.1467-8659.2011.02063.x.])
#refentry("[4]", [Fernando, R. Percentage-closer soft shadows. In ACM SIGGRAPH 2005 Sketches, page 35, 2005. DOI: 10.1145\/1187112.1187153.])
#refentry("[5]", [Heitz, E., Dupuy, J., Hill, S., and Neubelt, D. Real-time polygonal-light shading with linearly transformed cosines. ACM Transactions on Graphics, 35(4):411:–41:8, 2016. DOI: 10.1145\/2897824.2925895.])
#refentry("[6]", [Liu, E., Llamas, I., Kelly, P., et al. Cinematic rendering in UE4 with real-time ray tracing and denoising. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, pages 289–319. Apress, 2019.])
#refentry("[7]", [Mara, M., McGuire, M., Bitterli, B., and Jarosz, W. An efficient denoising algorithm for global illumination. In High Performance Graphics, pages 3–1, 2017.])
#refentry("[8]", [Salvi, M. Anti-aliasing: Are we there yet? Open Problems in Real-Time Rendering, SIGGRAPH Course, 2015.])
#refentry("[9]", [Schied, C., Kaplanyan, A., Wyman, C., Patney, A., Chaitanya, C. R. A., Burgess, J., Liu, S., Dachsbacher, C., Lefohn, A., and Salvi, M. Spatiotemporal variance-guided filtering: Real-time reconstruction for path-traced global illumination. In Proceedings of High Performance Graphics, page 2, 2017.])
#refentry("[10]", [Schied, C., Peters, C., and Dachsbacher, C. Gradient estimation for real-time adaptive temporal filtering. Proceedings of the ACM on Computer Graphics and Interactive Techniques, 1(2):24:1–24:16, 2018. DOI: 10.1145\/3233301.])
#refentry("[11]", [Zheng, Z., Shiqiu, L., Jinglei, Y., Lu, W., and Ling-Qi, Y. Temporally reliable motion vectors for real-time ray tracing. Computer Graphics Forum (Proceedings of Eurographics 2021), 40(2):79–90, 2021. DOI: 10.1111\/cgf.142616.])
#refentry("[12]", [Zimmer, H., Rousselle, F., Jakob, W., Wang, O., Adler, D., Jarosz, W., Sorkine-Hornung, O., and Sorkine-Hornung, A. Path-space motion estimation and decomposition for robust animation filtering. Computer Graphics Forum, 34(4):131–142, 2015. DOI: 10.1111\/cgf.12685. Open Access This chapter is licensed under the terms of the Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International License (http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/), which permits any noncommercial use, sharing, distribution and reproduction in any medium or format, as long as you give appropriate credit to the original author(s) and the source, provide a link to the Creative Commons license and indicate if you modified the licensed material. You do not have permission under this license to share adapted material derived from this chapter or parts of it. The images or other third party material in this chapter are included in the chapter’s Creative Commons license, unless indicated otherwise in a credit line to the material. If material is not included in the chapter’s Creative Commons license and your intended use is not permitted by statutory regulation or exceeds the permitted use, you will need to obtain permission directly from the copyright holder.])
