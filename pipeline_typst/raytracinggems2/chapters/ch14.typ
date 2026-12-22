// 第 14 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(14, [参考路径追踪器])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Jakub Boksansky、Adam Marrs　NVIDIA
]
#heading(level: 2)[摘要]
把光线追踪加入实时渲染器，使得创建以前不可能的美丽动态效果——软阴影、反射、折射、间接光照甚至焦散——成为可能。这些效果要无伪影实时运行需要大量调优与优化；若实时渲染引擎能渐进生成“已知正确”的参考图像进行对比，这一过程会简化。本章逐步实现一个简单但功能足够的路径追踪器来充当这样的参考。

#heading(level: 2)[14.1　引言]
随着 DirectX Raytracing（DXR）与 Vulkan Ray Tracing（VKR）API 引入，可把光线追踪集成进基于 DirectX 与 Vulkan 的实时渲染引擎。这些新 API 提供光线追踪所需构件：(1) 快速构建空间加速结构；(2) 对其执行快速光线求交查询。关键是，新 API 为光线追踪操作提供对内存资源（缓冲、纹理）与光栅化已用的常见图形操作（纹理采样）的完全访问，从而可复用现有几何处理、材质求值与后处理代码，构建光线追踪与光栅化协同工作的混合渲染器。混合光线-光栅渲染器的一个显著优势是可选择场景采样方式：光栅化从单一视点提供高效空间相干的光线与表面材质求值，光线追踪则从任意点任意方向方便地做非相干光线-表面求值。任意光线投射带来的灵活性……

#note([脚注 1:NVIDIA RTX 2000 系列可一次光栅化四个任意视点,但通用硬件多视点光栅化不常见。])
#fig([图 14-1], [Evermotion Archinteriors Vol. 48（Blender 包 \[5\]）中的室内场景，用我们的参考路径追踪器以每像素 125,000 条路径渲染。], image("../figures/ch14_fig01.png", width: 11.98cm))
……使混合实时渲染器能更自然地生成并累积场景准确样本构建参考图像，而不受光栅化离散化伪影（如阴影贴图）限制。本章讨论如何在混合渲染器中实现路径追踪器，以生成引擎内参考图像，与实时代码路径中新算法、近似与优化的输出对比。讨论自相交处理、重要性采样与多光源求值技巧，聚焦渐进达到“真实”质量，偏好简单直接的代码而非运行时性能优化。噪声等伪影的减少在其他章节描述。图 14-1 为 Evermotion Archinteriors Vol. 48（Blender 包 \[5\]）室内场景参考图，由基于 DXR 的路径追踪器渐进渲染，含每像素 125,000 条路径、每路径至多十次弹射。完整 C++ 与 HLSL 源代码见本书源代码网站及 https:\/\/github.com\/boksajak\/referencePT。

#fig([图 14-2], [蒙特卡洛单向路径追踪。左：光能量在环境中弹射前往相机。右：路径追踪器对左图光传输的模型，表面材质 BRDF 在每条光线……], image("../figures/ch14_fig02.png", width: 11.99cm))
#note([与表面相交。])
#heading(level: 2)[14.2　算法]
创建参考图像时，须选择最匹配用例的算法。路径追踪器有多种实现，各有权衡。《Physically Based Rendering》\[11\] 给出优秀综述。由于本章关注简单与高图像质量，我们选择实现蒙特卡洛单向路径追踪器。拆解其含义（从后往前）：1. 路径追踪通过构建光源与虚拟相机间的“路径”模拟光能量在环境中移动（光传输）；路径是若干光线段的组合，光线段是相机、环境表面和\/或光源之间的连接（图 14-2）。2. 单向指路径按单一（宏观）方向构建：可从相机走向光源或反之；我们的实现中路径只从相机出发（注意这与物理世界中光传播方向相反！）。3. 蒙特卡洛算法用随机采样近似困难或不可解的积分；路径追踪器近似的是渲染方程，追踪更多路径既能 (a) 提高积分近似精度，也能 (b) 产生更好图像。由于路径计算昂贵，我们随时间累积每条路径的结果颜色构建最终图像。

#heading(level: 2)[14.3　实现]
在引擎中实现参考路径追踪器前，最好先了解现代光线追踪 API 基础。DXR 与 VKR 引入新着色器阶段（光线生成、最近命中、任意命中、求交）、加速结构构建函数、光线调度函数与着色器管理机制。详情参见《Ray Tracing Gems》\[6\] 第 3 章“DirectX Raytracing 简介”\[19\]、同名 SIGGRAPH 课程 \[18\] 及本书第 16 章；API 无关的深入理解见 Shirley 的《Ray Tracing in One Weekend》系列 \[13\]。本章示例用 DXR 实现，扩展免费提供的 IntroToDXR 示例 \[10\]。高层上，用新 API 在 GPU 上做光线追踪的步骤如下：；启动时：初始化支持光线追踪的 DirectX 设备；编译着色器并创建光线追踪管线状态对象；分配并初始化着色器表内存。；主循环：更新几何体底层加速结构（BLAS）；更新实例顶层加速结构（TLAS）；调度光线生成着色器组。基本执行模型就绪后，下面各节描述参考路径追踪器关键元素的实现。

#heading(level: 3)[14.3.1　加速结构内存]
加速结构内存分配的深入细节常被初学者教程（合理地）省略；但把 GPU 路径追踪器集成进现有渲染引擎时，加速结构内存管理是更高优先级话题。有两种情形需为加速结构分配内存：(1) 存储已构建的 BLAS 与 TLAS；(2) 作为 API 运行时构建加速结构期间的中间“scratch”缓冲。

已构建加速结构的内存可与几何体内存采用同一系统管理，因为其生命周期与所表示网格绑定；scratch 缓冲则是临时的，构建完成后可调整大小或完全释放，这提供了通过更精明管理降低总内存占用的机会。基本策略是分配单个预定义大小的内存块用于构建所有加速结构；当前构建超出容量时增大内存块。加速结构通常只需较少内存（相对现代 GPU 容量），很多情况下可通过自动场景漫游预确定最大内存用量。其优缺点都源于简单：由于内存块任何部分都可能在使用，调整大小\/释放须推迟到所有加速结构构建完成，导致最坏情况内存需求。为降低总内存，另一方法把 BLAS 构建串行化（某种程度上），并让多个构建复用 scratch 内存：构建间插入屏障确保 scratch 块可安全复用后再执行后续 BLAS 构建。该过程可在单帧或跨多帧内完成；并行 BLAS 构建数与当前构建组所需最大内存之间的平衡由应用约束与目标硬件能力决定。跨多帧摊销构建对含大量网格的场景尤其有用。

#heading(level: 3)[14.3.2　主光线]
开始追踪光线！先实现追踪主（相机）光线的光线生成着色器，这是得到第一幅光线追踪图像并确认管线工作最快的步骤。为与光栅化输出直接比较，主光线从光栅化器所用的同一 4×4 视图与投影矩阵提取原点与方向；用相机基向量、图像宽高比与相机垂直视场（fov）组合主光线方向，见清单 14-1。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 14-1　生成与光栅化器输出匹配的主射线的 HLSL 代码。]
```
  float2 pixel = float2(DispatchRaysIndex().xy);
  float2 resolution = float2(DispatchRaysDimensions().xy);

  pixel = (((pixel + 0.5f) / resolution) * 2.f - 1.f);
  generatePinholeCameraRay(pixel);

  RayDesc generatePinholeCameraRay(float2 pixel)
  {
     // Set up the ray.
     RayDesc ray;
     ray.Origin = gData.view[3].xyz;
     ray.TMin = 0.f;
     ray.TMax = FLT_MAX;

     // Extract the aspect ratio and fov from the projection matrix.
     float aspect = gData.proj[1][1] / gData.proj[0][0];
     float tanHalfFovY = 1.f / gData.proj[1][1];

     // Compute the ray direction.
     ray.Direction = normalize(
        (pixel.x * gData.view[0].xyz * tanHalfFovY * aspect) -
        (pixel.y * gData.view[1].xyz * tanHalfFovY) +
        gData.view[2].xyz);

     return ray;
  }
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 14-1　（清单 14-1 说明）注意宽高比与视场从投影矩阵提取，相机基向右（gData.view\[0\].xyz）、向上（gData.view\[1\].xyz）、向前（gData.view\[2\].xyz）从视图矩阵读取。若视图与投影矩阵在 GPU 上只以组合的 view-projection 矩阵提供，也可对其逆矩阵（通常也有）应用以从标准化设备坐标空间“反投影”屏幕点；但不推荐，因为投影矩阵中的近远平面设置在反向变换时会造成数值精度问题。主光线构造详见第 3 章。测试主光线可用内置 DXR 变量可视化：例如到最近表面的命中距离（RayTCurrent()）产生类似深度缓冲的图像；更有色彩的可视化可为被交几何的实例索引（InstanceIndex()）与三角形重心坐标（BuiltInTriangleIntersectionAttributes.barycentrics）输出唯一颜色（图 14-3）。示例中有哈希整数为颜色的函数 hashToColor(int)。实现分屏或快速切换选项以并排比较光线追踪与光栅化图像也很有用：即使只显示反照率或命中距离，也能揭示微妙不匹配，如因缺少屏障或加速结构构建竞态导致几何缺失或闪烁；另一常见问题是实例化网格位置错误，因为 DXR API 期望行主序变换矩阵而非 HLSL 典型列主序打包矩阵。]
```
the projection matrix and the camera basis right (gData.view[0].xyz), up
(gData.view[1].xyz), and forward (gData.view[2].xyz) vectors are read
```
来自视图矩阵;若视图与投影矩阵在 GPU 上仅作为单个矩阵提供……

#fig([图 14-3], [可视化几何实例索引（左）与三角形重心坐标（右），有助于测试主光线追踪是否正常。], image("../figures/ch14_fig03.png", width: 11.98cm))
相交几何(InstanceIndex())与三角形重心坐标(#h(0pt, weak: true);BuiltInTriangleIntersectionAttributes#h(0pt, weak: true);)……

#heading(level: 3)[14.3.3　加载几何与材质属性]
主光线已能遍历加速结构并与场景几何求交，下一步是加载被交表面的几何与材质属性。示例在光线追踪与光栅化中都用无绑定方式访问 GPU 资源：用一组包含场景全部几何与材质数据的线性缓冲，并标记为任何着色器调用可访问。光线追踪的主要区别是几何的索引与顶点数据（位置、纹理坐标、法线）须在着色器中显式加载并手动插值。为此把几何与材质数据的缓冲索引编码存入每个 TLAS 几何实例描述符的 24 位实例 ID 参数：如图 14-4，包含几何索引与顶点数据数组的缓冲索引打包进实例 ID 高 14 位，材质索引打包进低 10 位（限制唯一几何与材质条目数分别为 16,384 与 1,024）。最近（或任意）命中着色器用 InstanceID() 读取编码值、解码并加载对应材质与几何数据。清单 14-2 给出两个互补 HLSL 函数。

#fig([图 14-4], [使用编码实例 ID 的无绑定几何与材质数据访问。], image("../figures/ch14_fig04.png", width: 11.98cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 14-2　Listing 14-2. 编码与解码几何、材质索引的 HLSL。]
```
  inline uint packInstanceID(uint materialID , uint geometryID) {
     return ((geometryID & 0x3FFF) << 10) | (materialID & 0x3FF);
  }

  inline void unpackInstanceID(uint instanceID , out uint materialID ,
                        out uint geometryID) {
     materialID = instanceID & 0x3FF;
     geometryID = (instanceID >> 10) & 0x3FFF;
  }
```
场景使用的几何与材质数据;这些缓冲随后被标记为任何调用可访问……

#fig([图 14-5], [光线生成着色器输出的各种属性可视化，从左到右：基础色、法线、世界空间位置、纹理坐标。], image("../figures/ch14_fig05.png", width: 11.98cm))
#block(above: 0.5em, below: 0.5em, width: 88%)[#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 9.1pt)
图 14-5　。]
为确认几何与材质数据正确加载和插值，可从光线生成着色器输出类 G-buffer 可视化：几何数据（世界空间位置、几何法线、纹理坐标）与材质属性（反照率、着色法线、粗糙度等），并与光栅化器生成的 G-buffer 可视化直接比较（图 14-5）。

#heading(level: 3)[14.3.4　随机数生成]
14.3.4　随机数生成

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 14-3　每个路径追踪器核心都有随机数生成器（RNG）。路径追踪器模拟光传输时，材质、光源、程序化纹理等采样都需随机数。长周期的高质量 RNG 是路径追踪的关键工具，确保每个样本都朝降低噪声、提高渲染方程近似且无偏的方向有效推进。我们依赖伪随机数——统计性质与真随机数相同，由单一初始种子确定性生成。GPU 上常见做法是在着色器运行时计算伪随机数，快速流行的方法是 xorshift 函数或线性同余生成器（LCG），以哈希函数播种 \[12\]。首先对当前像素屏幕坐标与帧号哈希建立 RNG 随机种子（清单 14-3），确保相邻像素空间上及后续帧时间上随机数分布良好；使用 Jenkins 的 one\_at\_a\_time 哈希 \[8\]，也可用 Wang 哈希 \[17\] 等快速哈希。之后每个新随机数通过把种子转为浮点数并再次哈希生成（清单 14-4）。注意 rand 函数会修改 RNG 状态；生成数是构成无符号整数的随机位序列，需转为 \[0,1) 内浮点数：取高 23 位作为浮点尾数，符号位与指数设为零，产生 \[1,2) 范围数值再减一移到 \[0,1)。示例还包含近期的 PCG4D 生成器 \[7\]：输入四个数（像素屏幕坐标、帧号、当前样本号）返回四个随机数（清单 14-5）。]
```

```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 14-4　用 xorshift 随机数生成器产生随机数。]
```
the xorshift function to modify the RNG state in place and then converts the result to a random
```
#note([帧号;种子为 RNG 提供初始状态,每次生成新随机数时修改。])
```
  uint jenkinsHash(uint x) {
     x += x << 10;
     x ^= x >> 6;
     x += x << 3;
     x ^= x >> 11;
     x += x << 15;
     return x;
  }

  uint initRNG(uint2 pixel, uint2 resolution , uint frame) {
     uint rngState = dot(pixel, uint2(1, resolution.x)) ^ jenkinsHash(frame);
     return jenkinsHash(rngState);
  }
```

#note([浮点数。])
```
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 14-5　PCG4D 随机数生成器 \[7\] 的实现。]
```

```
把最高 23 位作为浮点数表示的尾数并设置……

#note([变换为四个随机数。])
```
```
PCG4D 所需四个输入在光线生成着色器中易得，但须传入其他着色器阶段（最近命中、任意命中）；为最佳性能，光线追踪着色器阶段间传递数据的载荷应尽量小，故把四个输入哈希为更紧凑的种子值再传递。Jarzynski 与 Olano \[7\] 的综述讨论了不同哈希与为后续样本更新哈希的策略。两种 RNG 都生成长周期均匀分布（白噪声），随机数总体分布良好，但不保证邻近像素在空间或时间上不出现相似随机数；因此使用低差异序列（如 Halton、Sobol）以及蓝噪声也有益，可改善收敛速度，但通常只对少数维度采样有用；蓝噪声等序列须预先计算，长度有限。蓝噪声改善采样详见第 24 章。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 14-6　实现累积缓冲(光线生成着色器)。]
```
     uint2 LaunchIndex = DispatchRaysIndex().xy;
     // Trace a path for the current pixel.
     // ...
     // Get the accumulated color.
     float3 previousColor = accumulationBuffer[LaunchIndex].rgb;

     // Add the current image's results.
     float3 accumulatedColor = previousColor + radiance;
     accumulationBuffer[LaunchIndex] = float4(accumulatedColor , 1.f);

     // Normalize the accumulated results to get the final result.
     return linearToSrgb(accumulatedColor / gData.accumulatedFrames);
```
#fig([图 14-6], [单帧路径追踪(左)与一百万个样本归一化累积结果(右)。], image("../figures/ch14_fig06.png", width: 11.98cm))
在少数维度上采样;某些序列(如蓝噪声)需预计算……

#heading(level: 3)[14.3.5　累积与抗锯齿]
有了光线追踪能力与可靠 RNG，就具备采样场景、累积结果并渐进细化图像的工具。如清单 14-6，渐进细化把每帧生成图像加入累积缓冲，显示前归一化累积颜色；图 14-6 比较单帧结果与多帧归一化累积结果。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 14-7　Listing 14-7. 抖动主光线方向以实现抗锯齿。]
```
       float2 pixel = float2(DispatchRaysIndex().xy);
       float2 resolution = float2(DispatchRaysDimensions().xy);

       // Add a random offset to the pixel's screen coordinates.
       float2 offset = float2(rand(rngState), rand(rngState));
       pixel += lerp(-0.5.xx, 0.5.xx, offset);

       pixel = (((pixel + 0.5f) / resolution) * 2.f - 1.f);
       generatePinholeCameraRay(pixel);
```
累积帧数用于确保把累积缓冲转为最终图像时各帧等权。累积缓冲用高精度 32 位浮点格式以容纳大量样本。注意光栅化管线典型渲染目标格式可依赖硬件在写结果时自动从线性转换到 sRGB；而光线追踪输出缓冲常用的无序访问视图目前不支持，故可能需手动把最终结果转换到 sRGB（示例用 linearToSrgb 函数）。累积不仅摊销计算路径的高成本，还对随机采样场景生成的图像自然抗锯齿。如清单 14-7，只需随机抖动光线方向（主光线以及材质求值光线）即可轻松实现抗锯齿：对主光线，这种鲁棒采样不仅消除几何混叠造成的锯齿边，还减轻欠采样纹理表面的摩尔纹。累积的便利属性使我们可放弃纹理 LOD 策略（mipmap 与光线微分），只采样任何纹理最高分辨率版本；由于当前图形硬件与 API 不支持光线追踪中的自动纹理 LOD，累积的收益使参考路径追踪器可避免相关代码与复杂性（以性能为代价）。若需提高性能并支持纹理 LOD（如实时渲染器实现光线追踪反射），可用《Ray Tracing Gems》\[2\]、《JCGT》\[1\] 及本书第 7、10 章的方法。

累积的这一便利性质使得可以省去纹理细节层次策略……

#fig([图 14-7], [基本路径追踪循环。], image("../figures/ch14_fig07.png", width: 11.98cm))
#heading(level: 3)[14.3.6　追踪路径]
14.3.6　追踪路径

#fig([图 14-8], [用白炉测试渲染的室内场景(白色漫反射材质)。], image("../figures/ch14_fig08.png", width: 11.98cm))
白炉测试中,可尝试用环境贴图值替代固定天空色;注意……

#fig([图 14-9], [BRDF 重要性采样：依据入射光线方向与表面属性选择反射光线方向；图中展示镜面瓣的若干可能方向（黑箭头）及一条被选中方向（蓝）。], image("../figures/ch14_fig09.png", width: 11.98cm))
#block(above: 0.5em, below: 0.5em, width: 88%)[#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 9.1pt)
图 14-7　重要性采样确保路径上每条新射线……]
……brdfPdf 是在所有可能方向中选择特定光线方向的概率密度函数（PDF），特定于所用重要性采样方法。示例中该过程封装在 sampleBrdf 函数：为路径下一条光线生成方向，并计算给定入射与反射方向组合的 BRDF 值（图 14-9）。入门 BRDF 实现建议从漫反射材质开始：入射光向所有方向均等反射，较易实现——在余弦加权半球内生成光线方向（示例中 #h(0pt, weak: true);sampleHemisphere#h(0pt, weak: true);），用 PDF brdfPdf = cos ω \/ π，使光线按渲染方程中的余弦项比例分布于表面上半球；Lambert 项 brdfWeight = diffuseColor\/π 可预先除以 PDF 并乘以余弦项，使 brdfWeight\/brdfPdf 等于表面漫反射颜色。为支持广泛基于物理的材质，我们组合游戏常用的镜面与漫反射 BRDF（见 Boksansky \[4\] 详述）。注意这些实现返回的 BRDF 值已除以 PDF 并考虑渲染方程余弦项，因此示例代码未显式显示这些计算。选择 BRDF 瓣：许多材质模型由两个或更多 BRDF 瓣组成，常见做法分别求值镜面与漫反射分量；渲染半透明或折射物体时还求值双向透射分布函数（BTDF）（详见第 11 章）。由于参考路径追踪器累积图像，可渐进采样材质 BRDF 所有瓣，同时每帧每个表面只追踪一条光线。随之而来的是选择：每次交点应采样哪个 BRDF 瓣？简单方案是以等概率随机选一个瓣，但可能采样对最终结果贡献不大的分量，例如高反射金属没有漫反射分量，无须采样漫反射瓣。为此我们 (a) 预先求值每瓣部分项以 (b) 估计瓣贡献，再 (c) 用估计设置选择该瓣的概率，估计贡献高的瓣获高概率、更常被选中。该方法需在选择前求值项数与整个选择过程效率间仔细权衡；注意某些项只有反射光线方向确定后才能求值，而生成方向代价昂贵。

以有意义的方式参与表面材质求值 \[9\]。brdfPdf 是概率……


#fig([图 14-10], [重要性采样与 BRDF 瓣选择：用随机数与概率 p\_specular 选择瓣；根据所选瓣把 throughput 除以 p\_specular 或 1 – p\_specular。], image("../figures/ch14_fig10.png", width: 11.98cm))
示例用图 14-10 的重要性采样算法实现 BRDF 瓣选择。选择镜面或漫反射瓣的概率作为其贡献估计 e\_specular 与 e\_diffuse：p\_specular = e\_specular \/ (e\_specular + e\_diffuse)，　(14.1)　其中 e\_specular 等于 Fresnel 项 F。我们用着色法线而非微面法线（即视线与反射方向的半向量）求值 F，因为真实微面法线只有通过采样镜面瓣算出反射光线方向后才知道。这对多数材质效果尚可，但对掠射角观察的粗糙表面效率较低。估计 e\_diffuse 只基于表面漫反射率；视材质模型组合漫反射与镜面瓣的方式，e\_diffuse 可能还需乘以 1 – F。该方法简单快速，但有时会产生很小的瓣贡献估计（如带轻微镜面高光的粗糙材质，或仅微弱半透明的物体），低概率估计会使某些瓣欠采样，在图像中表现为“椒盐”图案；除以小概率值还会引入数值精度问题与 firefly 伪影。解决方法是当 p\_specular 不等于 0 或 1 时钳制到 \[0.1, 0.9\]，确保估计很小时每个有贡献瓣仍具合理最小采样频率。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 14-8　Listing 14-8. 用俄罗斯轮盘决定路径是否终止。]
```
       if (bounce > MIN_BOUNCES) {
          float rr_p = min(0.95f, luminance(throughput));
          if (rr_p < rand(rngState)) break;
          else throughput /= rr_p;
       }
```
#block(above: 0.5em, below: 0.5em, width: 88%)[#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 9.1pt)
图 14-11　这项改进使我们能够提高最大数量……]
终止路径追踪循环：由于迭代投射光线追踪路径，须处理循环终止。光路径在携带的光能量完全吸收或路径离开场景到天空时自然结束，但达到该状态可能需要极多次弹射；封闭室内场景中路径可能永不离开场景。为防止无限长路径，定义最大弹射次数并在达到时终止循环（图 14-7）。过早终止会引入偏倚，但永远遇不到光的路径不必要且限制性能。为权衡，用俄罗斯轮盘决定是否提前终止不重要路径——不重要路径指遇到使 throughput 大幅下降的表面、对最终图像贡献不显著的路径。如清单 14-8，每次非主光线追踪前运行俄罗斯轮盘，基于路径 throughput 的亮度随机决定终止（终止概率钳制至多 0.95，使即便完美镜面也可能终止）；为避免终止引入偏倚，未终止路径的 throughput 按终止概率增大。允许在最初几次弹射（示例为 3 次）后才开始俄罗斯轮盘终止，防止光路径过早结束。

俄罗斯轮盘赌集成到路径追踪循环中如……

俄罗斯轮盘集成见第 14-11 图，它允许增加路径最大弹射数并确保计算时间主要花在需要处。表面法线：路径光线段可能从任一侧与表面相交（不只是朝相机一侧），因此光线追踪时最好禁用背面剔除（这也提高性能）；因而需特别小心确保表面两侧都有正确法线。如清单 14-9，与入射光线同向的法线取反。一个相关问题是从光线所出发表面报告相交的自相交：当因数值精度不足使光线原点被错误放到表面另一侧时发生。简单解法是沿法线把原点移开小固定量 ϵ（ϵ≈0.001），但不通用且几乎总引入漏光与断开的阴影。为避免这些问题，采用《Ray Tracing Gems》\[16\] 第 6 章的改进方法，计算防止自相交所需最小偏移（图 14-12）。注意当光线\/表面交点位置由三角形顶点位置计算并用重心坐标插值而非用光线原点、方向与命中距离时，该方法效果最好（更精确）；该方法还允许把反射光线的 TMin 设为零，只通过更新光线原点即可防止自相交。

#fig([图 14-11], [带俄罗斯轮盘赌路径终止的改进路径追踪循环。], image("../figures/ch14_fig11.png", width: 11.98cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 14-9　Listing 14-9. 背面法线反转。]
```
     float3 V = -ray.Direction;
     if (dot(geometryNormal , V) < 0.0f) geometryNormal *= -1;
     if (dot(geometryNormal , shadingNormal) < 0.0f) shadingNormal *= -1;
```
追踪射线(也提升性能)。因此需特别小心确保……


#fig([图 14-12], [示例中的 offsetRay 方法根据光线\/表面交点 P 计算新光线原点 P′，最小化数值精度不足导致的自相交与漏光。], image("../figures/ch14_fig12.png", width: 11.98cm))
#block(above: 0.5em, below: 0.5em, width: 88%)[#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 9.1pt)
图 14-13　在每个光线\/表面交点随机选一个光源……]
#heading(level: 3)[14.3.7　虚拟光源与阴影光线]
天空照明在外景和开放室内场景中产生漂亮结果，但发射物体（光源！）是照亮室内场景的另一重要组成。本节讨论虚拟光源与阴影光线，这种对光源的特殊处理有时称为下一事件估计。支持虚拟光源需修改路径追踪循环（图 14-13）：从光源中采样（示例中 sampleLight）并投射阴影光线确定光源与表面间可见性；若表面能看见该光源，对光源求值表面 BRDF、除以光源采样 PDF，把结果乘以 throughput 加入路径 radiance（类似处理发射几何）。过程示于图 14-14。由于点光源只是空间中无面积的位置，其贡献随光源与表面距离趋近零而趋于无穷，产生奇点，导致无效值（NaN）与 firefly 伪影，路径追踪器须缓解。求值点光源时使用 Yuksel 的方法 \[20\] 避免该障碍，清单 14-10 给出实现。示例支持点光源与方向光，也可按需实现更多类型；调试用自动在场景放置一个方向光（太阳）与一个附在相机上的点光源（头灯）。为提升光源求值性能，为阴影光线追踪创建专门 DXR 命中组（这些光线只需确定可见性），在管线中跳过 closest-hit 着色器。


#fig([图 14-13], [修改以支持虚拟光源的路径追踪循环。], image("../figures/ch14_fig13.png", width: 11.98cm))
#fig([图 14-14], [带虚拟光源的路径追踪循环示意：生成主光线（黄）并投射；每个表面交点除 BRDF 瓣光线（蓝）外，还向所选光源投射阴影光线（绿）。], image("../figures/ch14_fig14.png", width: 11.98cm))

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 14-10　在路径追踪器中求值虚拟光源。]
```
    Light light;
    float lightWeight;
    sampleLight(rngState, hitPosition , geometryNormal , light, lightWeight);

    // Prepare data needed to evaluate the light.
    float lightDistance = distance(light.position, hitPosition);
    float3 L = normalize(light.position - hitPosition);

    // Cast shadow ray toward the light to evaluate its visibility.
    if (castShadowRay(hitPosition , geometryNormal , L, lightDistance))
    {
       // Evaluate BRDF and accumulate contribution from sampled light.
       radiance += throughput * evalCombinedBRDF(shadingNormal , L, V, material)
           * (getLightIntensityAtPoint(light, lightDistance) * lightWeight);
    }
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 14-11　从所有光源中均匀随机选择光源。]
```
    uint randomLightIndex =
          min(gData.lightCount - 1, uint(rand(rngState) * gData.lightCount));
    light = gData.lights[randomLightIndex];
    lightSampleWeight = float(gData.lightCount);
```
#heading(level: 2)[选择光源]
多数情况下，对所有表面向场景所有虚拟光源求值并投射阴影光线并不现实。上节依赖 sampleLight 函数在每个光线\/表面交点从全部光源中选一个虚拟光源，但什么是“正确”光源、应如何工作？如清单 14-11，简单方案是用均匀分布从光源列表随机选一个，概率 1\/N（N 为光源数，清单 14-10 的 lightWeight 为该 PDF 的倒数，类似 BRDF 采样）。该方法直接但噪声大，因为不考虑所选光源亮度或距离。另一端，昂贵方案可对所有光源求值表面 BRDF 以建立各光源选择概率，再按实际贡献做重要性采样。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 14-12　Listing 14-12. 用 any-hit 着色器实现 alpha 测试透明……]
```

```
两种方案间合理折中是 Talbot \[15\] 提出的基于重采样的方法：不为所有光源求值完整表面 BRDF，而用简单均匀分布随机选少数候选（约 8 个），再对候选光源求值完整或部分 BRDF 并按贡献随机选择一个。这样能快速丢弃表面背向的光源，更常选择可见、更亮、更近的光源。示例中该方法在 sampleLightRIS 函数；光源选择与重采样详见第 22、23 章。透明：透明与半透明表面渲染是图形学经典挑战，实时光线追踪为改进现有实时透明技术提供强大新工具。示例（清单 14-12）包含简单 alpha 测试透明模式：比较表面 alpha 与指定阈值，按结果忽略交点。搜索最近命中时对每个被交表面调用 any-hit 着色器，从而可在表面 alpha 低于透明阈值时忽略命中。alpha 值常来自纹理，须在所有 any-hit 调用中加载，开销较大，故最好确保 any-hit 只对透明材质几何执行：在 DXR 中把表示完全不透明表面的 BLAS 几何标记 #h(0pt, weak: true);D3D12\_RAYTRACING\_GEOMETRY\_FLAG\_OPAQUE#h(0pt, weak: true);。

#note([搜索最近命中时对每个被测表面执行相当多操作。])
```
  MaterialData mData = materials[materialID];
  float opacity = mData.opacity;

  if (mData.baseColorTexIdx != -1) {
     float3 barycentrics = float3((1.0f - attrib.uv.x - attrib.uv.y), attrib.
         uv.x, attrib.uv.y);
     VertexAttributes vertex = GetVertexAttributes(geometryID , PrimitiveIndex
         (), barycentrics);
     opacity *= textures[mData.baseColorTexIdx].SampleLevel(linearSampler ,
         vertex.uv, 0.0f).a;
  }

  if (opacity < mData.alphaCutoff) IgnoreHit();
```
alpha 测试透明只触及透明给渲染过程带来复杂性的一点皮毛；该主题值得单独一章（或一本书！）——半透明表面渲染详见第 11 章。14.3.8 散焦模糊：散焦模糊（景深或散景）是有趣视觉 effects，光栅化渲染器难以实现，路径追踪器却容易：以实现真实相机镜头光传输的方式生成主光线，再随时间累积多帧平滑结果。示例包含薄透镜模型简单实现（#h(0pt, weak: true);generateThinLensCameraRay#h(0pt, weak: true); 函数），详见第 1 章与《Physically Based Rendering》\[11\]。

#heading(level: 2)[14.4　结论]
本章所述路径追踪器相对简单，但适合为游戏渲染高质量参考，并作为开发实时效果的实验平台；它已在某未发布 3A 游戏开发中使用并证明有帮助。配套示例免费提供，包含可工作的路径追踪器，可无限制扩展并集成到游戏引擎。该路径追踪器有多方面可改进，包括支持折射、体积与次表面散射，以及降噪与性能优化，以在实时帧率下产生无噪声结果。本书其他章节、前卷 \[6\] 与《Physically Based Rendering》\[11\] 也是改进的绝佳灵感来源。博客“Effectively Integrating RTX Ray Tracing into a Real-Time Rendering Engine”\[14\] 与“Optimizing VK\/VKR and DX12\/DXR Applications Using Nsight Graphics: GPU Trace Advanced Mode Metrics”\[3\] 提供把实时光线追踪集成进现有引擎与性能优化的指导。

#heading(level: 2)[参考文献]
#refentry("[1]", [Akenine-Möller, T., Crassin, C., Boksansky, J., Belcour, L., Panteleev, A., and Wright, O. Improved Shader and Texture Level of Detail Using Ray Cones. Journal of Computer Graphics Techniques, 10(1):1–24, 2021. http:\/\/jcgt.org\/published\/0010\/01\/01\/.])
#refentry("[2]", [Akenine-Möller, T., Nilsson, J., Andersson, M., Barré-Brisebois, C., Toth, R., and Karras, T. Texture Level of Detail Strategies for Real-Time Ray Tracing. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, chapter 20, pages 321–345. Apress, 2019.])
#refentry("[3]", [Bavoil, L. Optimizing VK\/VKR and DX12\/DXR Applications Using Nsight Graphics: GPU Trace Advanced Mode Metrics. NVIDIA Developer Blog, https:\/\/developer.nvidia.com\/blog\/optimizing-vk-vkr-and-dx12-dxr-applications- using-nsight-graphics-gpu-trace-advanced-mode-metrics, March 30, 2020. Accessed March 17, 2021.])
#refentry("[4]", [Boksansky, J. Crash Course in BRDF Implementation. https:\/\/boksajak.github.io\/blog\/BRDF, February 28, 2021. Accessed March 17, 2021.])
#refentry("[5]", [Evermotion. 3D Archinteriors Vol. 48 for Blender. https:\/\/www.turbosquid.com\/3d-models\/3d-archinteriors-vol-48-blender-1308896, 2021. Accessed March 17, 2021.])
#refentry("[6]", [E. Haines and T. Akenine-Möller, editors. Ray Tracing Gems: High-Quality and Real-Time Rendering with DXR and Other APIs. Apress, 2019.])
#refentry("[7]", [Jarzynski, M. and Olano, M. Hash Functions for GPU Rendering. Journal of Computer Graphics Techniques, 9(3):20–38, 2020. http:\/\/jcgt.org\/published\/0009\/03\/02\/.])
#refentry("[8]", [Jenkins, B. Hash Functions. Dr. Dobb’s, https:\/\/www.drdobbs.com\/database\/algorithm-alley\/184410284, September 1, 1997. Accessed March 17, 2021.])
#refentry("[9]", [Kahn, H. and Marshall, A. Methods of Reducing Sample Size in Monte Carlo Computations. Journal of the Operations Research Society of America, 1(5):263–278, 1953. DOI: 10.1287\/opre.1.5.263.])
#refentry("[10]", [Marrs, A. Introduction to DirectX Raytracing. https:\/\/github.com\/acmarrs\/IntroToDXR, 2018. Accessed March 17, 2021.])
#refentry("[11]", [Pharr, M., Jakob, W., and Humphreys, G. Physically Based Rendering: From Theory to Implementation. Morgan Kaufmann, third edition, 2016.])
#refentry("[12]", [Reed, N. Quick and Easy GPU Random Numbers in D3D11. http:\/\/www.reedbeta.com\/blog\/quick-and-easy-gpu-random-numbers-in-d3d11\/, January 12, 2013. Accessed March 17, 2021.])
#refentry("[13]", [Shirley, P. Ray Tracing in One Weekend. https:\/\/raytracing.github.io\/books\/RayTracingInOneWeekend.html, 2018. Accessed March 17, 2021.])
#refentry("[14]", [Sjoholm, J. Effectively Integrating RTX Ray Tracing into a Real-Time Rendering Engine. NVIDIA Developer Blog, https:\/\/developer.nvidia.com\/blog\/effectively-integrating-rtx- ray-tracing-real-time-rendering-engine, October 29, 2018.])
#refentry("[15]", [Talbot, J., Cline, D., and Egbert, P. Importance Resampling for Global Illumination. In Eurographics Symposium on Rendering, pages 139–146, 2005. DOI: 10.2312\/EGWR\/EGSR05\/139-146.])
#refentry("[16]", [Wächter, C. and Binder, N. A Fast and Robust Method for Avoiding Self-Intersection. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, chapter 6, pages 77–85. Apress, 2019.])
#refentry("[17]", [Wang, T. Integer Hash Function. http:\/\/web.archive.org\/web\/20071223173210\/http: \/\/www.concentric.net\/\~Ttwang\/tech\/inthash.htm, 1997. Accessed March 17, 2021.])
#refentry("[18]", [Wyman, C., Hargreaves, S., Shirley, P., and Barré-Brisebois, C. Introduction to DirectX Raytracing. ACM SIGGRAPH 2018 Courses, http:\/\/intro-to-dxr.cwyman.org, 2018.])
#refentry("[19]", [Wyman, C. and Marrs, A. Introduction to DirectX Raytracing. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, chapter 3, pages 21–47. Apress, 2019.])
#refentry("[20]", [Yuksel, C. Point Light Attenuation Without Singularity. In ACM SIGGRAPH 2020 Talks, 18:1–18:2, 2020. DOI: 10.1145\/3388767.3407364.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
第 2 部分　API 与工具

#heading(level: 2)[第 2 部分　API 与工具]
自 NVIDIA RTX 技术把光线追踪硬件加速引入消费级 GPU 以来，支持光线追踪的游戏与应用数量激增，需要与 DirectX、Vulkan 或 OptiX 等标准光线追踪 API 对接的开发者也随之激增。本部分致力于实用介绍一些 API 与工具，帮助当代开发者学习并在工作中应用光线追踪。第 15 章《揭开着色器绑定表的面纱》简洁讲解当今光线追踪 API 最棘手部分之一如何工作：着色器绑定表以让 GPU 光线追踪新手困惑而著称，该章详述它究竟是什么、能干什么、API 如何在运行时计算表中索引，并给出常见用例与设置方法的具体示例。第 16 章《Vulkan 光线追踪简介》完整介绍使用 Vulkan API 光线追踪扩展；与第一本《Ray Tracing Gems》的“DirectX Raytracing 简介”精神相似：自第一本书出版以来，Khronos Group 通过一组扩展把光线追踪支持引入 Vulkan API，为 DirectX Raytracing 与 OptiX 用户提供熟悉的 API；这些 Vulkan 扩展以标准化跨平台方式访问硬件加速光线追踪，并与基于 Vulkan 光栅化的应用无缝集成，附有完整可运行示例应用源码。第 17 章《在 DirectX Raytracing 中使用无绑定资源》展示如何避免 DirectX 光栅化中常见的显式资源绑定模式：借助无绑定技术，着色器可访问所有已加载纹理与其他资源，代码也更简单；由于光线可能随机与场景任何东西相交，光线追踪中对资源的全局随机访问至关重要，某些情况下新的无绑定模式是 DirectX 光线追踪唯一实用的方法；附完整无绑定路径追踪器示例源码。第 18 章《WebRays：Web 上的光线追踪》介绍为在 Web 浏览器中进行光线追踪而构建的新 API，把硬件加速光线追踪访问扩展到 Web 应用；WebRays 目前驱动网站 Rayground，使用户能在浏览器中开发并运行光线追踪应用；它支持通过 WebGL 以 GLSL 编写的着色器，并提供 JavaScript 宿主侧 API 与 GLSL 设备侧 API 实现硬件加速光线\/三角形求交；该光线投射 API 被设计为同时支持波前与巨内核风格架构，并为用户想要的任何光线追踪管线风格留出空间。第 19 章《渲染图像误差的可视化与交流》为开发者提供评估渲染算法图像质量表现的有用工具与框架：FLIP 工具实现感知误差度量，模仿许多专家评估图像的方式——在旧图与新图间来回切换观察哪些部分变化；该章涵盖高动态范围与低动态范围图像的渲染误差测量，讨论如何阅读、思考与分析此类测量，并把方法应用于一个新示例渲染算法的评估，展示如何评估与选择渲染参数；工具开源，提供 CPU 与 GPU 实现。

这类图案是 DirectX 光线追踪唯一实用的方法;完整源码示例……

David Hart

