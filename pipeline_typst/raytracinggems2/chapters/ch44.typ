// 第 44 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(44, [路径追踪 RBF 粒子体积])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Aaron Knoll、Gregory P. Johnson、Johannes Meng　Intel Corporation
]
Aaron Knoll、Gregory P. Johnson、Johannes Meng　Intel Corporation

#heading(level: 2)[摘要]
粒子体积数据常见于宇宙学、分子动力学等科学计算应用，也日益见于烟尘与流体动画。直接路径追踪粒子数据历来颇具挑战：多数已有方法依赖转换为结构化体积、切片或 splatting 等代理几何，或专为光线投射而非路径追踪优化的特殊技术。然而，无简化地渲染粒子、并完全控制体积重建滤波器，同时与日益普及的光线追踪 API 保持一致，仍是理想目标。本章详述一种利用径向基函数（RBF）模型快速遍历、采样与路径追踪粒子体积的方法，用 Intel Open Volume Kernel Library（VKL）与 OSPRay 渲染框架实现，但适用于通用光线追踪架构。

#heading(level: 2)[44.1　引言]
44.1　引言

……展示如何高效路径追踪 RBF 体积。我们的渲染器类似 Raab \[16\] 的 Woodcock 追踪体积路径追踪器，不同之处在于：在体积采样内核 API（Intel Open Volume Kernel Library \[7\]）内实现 RBF 重建；利用区间迭代器进行空间跳跃；在 Intel OSPRay \[17, 8\] 渲染框架中抽象渲染方法（光线投射、带环境光遮蔽的光线投射与路径追踪）。该方法也适用于其他光线追踪软件架构，包括 NVIDIA OptiX \[13\]。

#heading(level: 2)[44.2　概述]
#heading(level: 3)[44.2.1　RBF 与 SPH 场]
径向基函数是粒子中心距离的连续实值函数 ϕ。RBF 标量场 Φ 通过求和对空间点 x 有贡献的所有粒子的核定义：d\_i(x) = ‖x – x\_i‖，Φ(x) = Σ ϕ\_i(d\_i(x))。　(44.1)

光滑粒子流体动力学是 RBF 的扩展，施加单位分解规则。选择 ϕ 时可选无限支撑核或紧支撑核（如多项式）。我们实现使用高斯核：ϕ\_i(x) = w\_i e^(–(1\/2)(d\_i(x)\/r\_i)²)，　(44.2)　其中 w\_i 为权重，r\_i 为高斯半径。实践中在支撑半径 σ r\_i 处截断（默认 σ = 3），可依所选传递函数与用户性能需求改变。

#heading(level: 3)[44.2.2　体渲染与 delta tracking]
辐射传输方程（RTE）\[1, 9\] 描述参与介质内沿光线 x(t) = o – t·ω 的发射、消光与内散射如何改变辐射亮度，依靠三个系数建模：散射系数 σs(t)、吸收系数 σa(t) 与发射系数 σe(t)。由于消光可来自吸收与外散射，常使用组合消光系数 σt(t) = σa(t) + σs(t)。相位函数是……

……概率密度函数 φ(ωi → ω)，建模来自方向 ωi 的入射辐射亮度中被散射进光线的部分。透射率 T(0, t) = exp(–∫\_0^t σt(s) ds)，RTE 的解可写成递归形式：L(0, ω) = ∫\_0^∞ T(0, t) · \\[σe(t) Le(t, ω) + σs ∫\_{4π} φ(ωi → ω) L(t, ωi) dωi\] dt。　(44.3)

#align(center, image("../figures/ch44_eq02.png", width: 5.11cm))
科学可视化中常假设介质不散射（σs = 0）以简化 RTE，只依赖发射与吸收：L(0, ω) = ∫\_0^∞ T(0, t) · σe(t) Le(t, ω) dt。　(44.4)

此外常使用传递函数依据底层标量场 Φ、颜色图 C 与不透明度图 α 修改 Le 与 T：Le(t, –ω) = Le(C(Φ(t)), –ω)，T(t, –ω) = T(α(Φ(t)), –ω)。　(44.5)　式 44.3 的数值积分需选择在何处、以何频率采样介质。最直接的方法在样本间取固定距离并用求积近似积分，适用于确定性体渲染（即光线步进），但可能导致欠采样伪影。在蒙特卡洛渲染（路径追踪）中，均匀采样必然引入偏倚；应随机生成到体积事件的距离，通常通过采样透射率函数实现。对均匀参与介质可解析完成；空间变化介质中流行方法是 Woodcock 等人 \[19\]：核心思想是用“虚拟”粒子填充介质使其基本均匀，再用新的有效消光系数 σt,max 应用通常解析采样：t = –ln(1 – ξ)\/σt,max，　(44.6)　其中 ξ∈\[0,1) 为均匀随机数。采样到事件后，须以概率 σt\/P\[virtual\] = 1 – σt\/σt,max 拒绝与虚拟粒子的交互。　(44.7)　由此得到既自适应又无偏的路径追踪算法。更全面的 delta tracking 比较见 \[15\]。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 44-1　然后更新内部节点的值域并存储……]
```

```
概率 σ\_t P\[virtual\]=1−σ\_t\/σ\_t,max (44.7);由此得到既……又……的路径追踪算法。

#heading(level: 2)[44.3　实现]
在 Intel OSPRay \[8\] 与 Open Volume Kernel Library（VKL）\[7\] 中的实现可用于广泛渲染应用：光线投射、带环境光遮蔽光线的光线追踪、隐式等值面渲染、基于 MPI 的分布式渲染与路径追踪。内核语言使用 ISPC \[6\]，语义类似 CUDA 或 HLSL，只是 uniform 变量假定在 SIMD 通道或计算线程间恒定。全部代码以 Apache 2.0 许可开源，维护于 OSPRay 与 Open VKL。

#heading(level: 3)[44.3.1　预处理与最大值估计：粒子体积的预处理流程为围绕单个粒子构建 BVH。用户给定 radiusSupportFactor（基础粒子半径的倍数，默认 3），决定 BVH 边界的紧致程度；较小值提高性能，代价是 RBF 截断可能导致伪影。随后用 Embree \[5\] 构建器建 BVH。对 delta tracking，准确知道最大密度值以确定式 44.6 的 σt,max 至关重要；此外，先验知道 BVH 节点上 RBF 场的局部值范围，可确定遍历体积时的基础采样率（光线投射或 delta tracking），把这些值映射到传递函数还能知道是否跳过整块区域。估计整个 RBF 场上的最大\/最小值是全局优化问题。我们实现一种启发式：迭代 BVH 叶节点（目前每叶建在一个粒子上），在每个叶节点内用一个小网格（如 10³ 点）求值 RBF 场 Φ，确定样本的局部最小\/最大值；样本用与渲染相同的内核计算（伪代码见清单 44-1）。最终得到全局最小\/最大值。]


#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 44-1　Listing 44-1. 求交与采样。]
```
  bool intersectAndSampleParticle(VKLParticleVolume *uniform self,
        uniform uint64 id, float &result, vec3f samplePos)
  {
    float value = 0.f;
    uniform vec3f particleCenter = get_vec3f(self->positions, id);
    uniform float radius = get_float(self->radii, id);
    uniform float w = get_float(self->weights, id);
    delta = samplePos - particleCenter;

    if (length(delta) < radius * self->radiusSupportFactor) {
     value = w * expf(-0.5f * dot(delta, delta) / (radius * radius));
    }
    result += value;

    if (self->clampMaxCumulativeValue > 0.f) {
     result = min(result, self->clampMaxCumulativeValue);
     // Early termination of RBF evaluation
     return all(result == self->clampMaxCumulativeValue);
    }
    return false;
  }

  inline float VKLParticleVolume_sample(const Sampler *uniform sampler,
          const vec3f &samplePos)
  {
    const VKLParticleVolume *uniform self =
       (const VKLParticleVolume *uniform)sampler->volume;

    float sampleResult = 0.f;
    traverseBVH(bvhRoot,
               sampler->volume,
               intersectAndSampleParticle ,
               sampleResult ,
               samplePos);
    return sampleResult;
  }
```
值估计最坏复杂度为 O(N³)，可能较昂贵。它适合行为不可预测的小数据集，如不同权重粒子显著重叠，或用户无法准确猜测累积最大值时；很多其他情形（如大型宇宙学数据集）用户手动指定 #h(0pt, weak: true);clampMaxCumulativeValue#h(0pt, weak: true); 并跳过该预处理即可。

#heading(level: 3)[44.3.2　Open VKL 中的 RBF 体积采样]
Open VKL 实现的核心是遍历围绕粒子数据构建的 BVH，并用自定义求交例程在采样位置 samplePos 求值 RBF、累加结果值。

为此调用 traverseBVH()（等价于 OptiX 中的 rtTrace()）。目前 Open VKL 用软件实现 BVH 遍历，原则上同样可利用硬件遍历。伪代码见清单 44-1。有两个值得注意的优化：内核用 #h(0pt, weak: true);radiusSupportFactor#h(0pt, weak: true); 显式把所选支撑半径之外的值钳制为零——较小支撑半径性能更好，但可能引入伪影；参数 #h(0pt, weak: true);clampMaxCumulativeValue#h(0pt, weak: true); 允许在累积结果已超过该值时提前结束 RBF 场求值，这在显著重叠区域特别有用，因为用户更关心体积数据的等值轮廓而非动态范围。高斯径向基函数的最后一个优点是其导数可解析计算并用于着色（如 Lambert 模型），已在 Open VKL API 中实现并暴露，感兴趣的读者可直接参考其源代码 \[7\]。

#heading(level: 3)[44.3.3　OSPRay 中的渲染]
有了该 RBF 体积采样机制，可与任何体渲染技术结合。我们使用抽象为任意 VKL 体积类型的体渲染代码，实现于 OSPRay \[8\]，同样用 ISPC 编写。清单 44-2 的伪代码展示用于步进体积的 delta tracking。区间迭代器是 Open VKL 的标准特性，也是一项重要优化：BVH 每个节点包含可在遍历时查询的值范围；若数据范围落在传递函数指定的兴趣范围之外，则该区间内完全无需计算样本。Open VKL 中空间跳跃的有效性取决于粒子数据的稀疏性与 44.3.1 节所述最大值估计的准确性。体积光线投射与隐式等值面渲染器的源码见 OSPRay \[8\]。

#heading(level: 2)[44.4　结果与结论]
评估 RBF 路径追踪性能具有挑战性，因为缺少参考点，尤其对我们的纯 CPU 实现而言。为……

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 44-2　Listing 44-2. Delta tracking。]
```
  float delta_tracking(VolumetricModel *uniform vModel,
                  range1f rInterval,
                  vec3f &o,
                  vec3f &w,
                  float &sigma_t, // Extinction coefficient
                  vec3f &albedo)
  {
    VKLIntervalIterator intervalIterator = vklInitIntervalIteratorV(
     vModel, o, w, rInterval, intervalIteratorBuffer);

    float t = 0.f;
    VKLInterval interval;
    while (vklIterateIntervalV(intervalIterator , &interval)) {
     t = interval.tRange.lower;

     const float maxOpacity =
      vModel->transferFunction ->getMaxOpacity(interval.valueRange));

     // Estimate sigma_max based on the interval value.
     const float sigma_max = vModel->densityScale * maxOpacity;
     if (sigma_max <= 0.f)
       continue;

     while (true) {
       // Delta tracking
      float xi = RandomSampler_getFloat(randomSampler);

       const float dt = -log(1.f - xi) / sigma_max;
       t += dt;
       if (t > interval.tRange.upper)
        break;

       xi = RandomSampler_getFloat(randomSampler);
       const vec3f p = o + t * w;

       const float sample = vklComputeSampleV(
          vModel->volume->vklSampler,
          (const varying vkl_vec3f *uniform) & p);
       if (isnan(sample))
        continue;

       const vec4f color =
       vModel->transferFunction ->get(vModel->transferFunction , sample);
       sigma_t = vModel->densityScale * color.w;

       // Rejection sampling
       if (xi < sigma_t / sigma_max) {
        albedo = make_vec3f(color);
        return t;
       }
     }
    }
    return inf;
  }
```
#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 44-1　参考数据集的性能（兆光线\/秒，MR\/s；参考图像以光线投射渲染显示）。]
#note([模态\/粒子体积\/结构体积\/球形体素\/路径追踪(MR\/s)1.44\/2.85\/5.0;光线投射(MR\/s)6.0\/11.4\/16.0;内存(GB)9.6\/10.6\/5.6。])
……本章目的，我们比较了粒子体积的光线投射与路径追踪、结构化体积以及渲染不透明球形字形的性能，见表 44-1。所用数据集为 5100 万粒子的 N 体宇宙学代码（HACC \[4\]）数据；比较用 2048³ 结构化体积。粒子与结构化体积渲染都需高采样率（每粒子半径 8 个样本，相当于 2048³ 下每体素 4 个样本）才能解析特征；即便如此，放大结构化体积仍可见欠采样的条纹伪影。作为参照，我们比较了 Embree 中不透明球体渲染性能。所有情形使用 2048 × 2048 帧缓冲、每粒子一个样本，性能以兆光线\/秒报告，运行于 Intel Xeon 8180M 的 28 核（2.5 GHz）。总体而言，路径追踪与光线投射都达到交互速率，虽非实时，仍有改进空间：GPU 实现（包括利用 GPU 光线追踪硬件的实现）值得关注且应为直接扩展；提高内存效率也重要（目前围绕单个粒子而非聚类构建 BVH，相对原始 float 粒子数据约有 5× 开销，可探索 \[2\] 的压缩或聚类方法）。总之，RBF 体积的优势在质量：必要时可检查模拟中的单个粒子元素，并确信没有遗漏或简化。delta tracking 结合基于局部值范围的区间迭代，可实现高效无偏的路径追踪。虽然专用光线投射方法（如 \[10\]）性能可能更优，但能路径追踪并在抽象体积采样接口（Open VKL）内工作的通用性很有价值。

基于局部值域的区间迭代允许高效无偏路径追踪。虽然……

#heading(level: 2)[参考文献]
#refentry("[1]", [Chandrasekhar, S. Radiative Transfer. Oxford, 1960.])
#refentry("[2]", [Gralka, P., Wald, I., Geringer, S., Reina, G., and Ertl, T. Spatial partitioning strategies for memory-efficient ray tracing of particles. In 2020 IEEE 10th Symposium on Large Data Analysis and Visualization (LDAV), pages 42–52, 2020.])
#refentry("[3]", [Green, S. Volumetric particle shadows. NVIDIA Developer Downloads, https:\/\/developer.download.nvidia.com\/assets\/cuda\/files\/smokeParticles.pdf, 2008.])
#refentry("[4]", [Habib, S., Pope, A., Finkel, H., Frontiere, N., Heitmann, K., Daniel, D., Fasel, P., Morozov, V., Zagaris, G., Peterka, T., et al. HACC: Simulating sky surveys on state-of-the-art supercomputing architectures. New Astronomy, 42:49–65, 2016.])
#refentry("[5]", [Intel. Intel Embree: High preformance ray tracing kernels. https:\/\/www.embree.org, 2020.])
#refentry("[6]", [Intel. Intel implicit SPMD program compiler. https:\/\/ispc.github.io.])
#refentry("[7]", [Intel. Intel Open Volume Kernel Library. https:\/\/www.openvkl.org, 2021.])
#refentry("[8]", [Intel. Intel OSPRay: The open, scalable, and portable ray tracing engine. https:\/\/www.ospray.org, 2021.])
#refentry("[9]", [Kajiya, J. T. The rendering equation. In Proceedings of the 13th Annual Conference on Computer Graphics and Interactive Techniques, pages 143–150, 1986.])
#refentry("[10]", [Knoll, A., Morley, R. K., Wald, I., Leaf, N., and Messmer, P. Efficient particle volume splatting in a ray tracer. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, pages 533–541. Apress, 2019.])
#refentry("[11]", [Knoll, A., Wald, I., Navratil, P., Bowen, A., Reda, K., Papka, M. E., and Gaither, K. RBF volume ray casting on multicore and manycore CPUs. Computer Graphics Forum, 33(3):71–80, 2014.])
#refentry("[12]", [Lorensen, W. E. and Cline, H. E. Marching cubes: A high resolution 3D surface construction algorithm. In Proceedings of the 14th Annual Conference on Computer Graphics and Interactive Techniques, pages 163–169, 1987.])
#refentry("[13]", [NVIDIA. NVIDIA OptiX ray tracing engine. https:\/\/developer.nvidia.com\/optix, 2021.])
#refentry("[14]", [Orthmann, J., Keller, M., and Kolb, A. Topology-caching for dynamic particle volume raycasting. In Vision, Modeling, and Visualization 2010, pages 147–154, 2010.])
#refentry("[15]", [Pharr, M., Jakob, W., and Humphreys, G. Physically Based Rendering: From Theory to Implementation. Morgan Kaufmann, 3rd edition, 2016.])
#refentry("[16]", [Raab, M. Ray tracing inhomogeneous volumes. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, pages 521–531. Apress, 2019.])
#refentry("[17]", [Wald, I., Johnson, G. P., Amstutz, J., Brownlee, C., Knoll, A., Jeffers, J., Günther, J., and Navrátil, P. OSPRay—A CPU ray tracing framework for scientific visualization. IEEE Transactions on Visualization and Computer Graphics, 23(1):931–940, 2016.])
#refentry("[18]", [Westover, L. Footprint evaluation for volume rendering. In Proceedings of the 17th Annual Conference on Computer Graphics and Interactive Techniques, pages 367–376, 1990.])
#refentry("[19]", [Woodcock, E, Murphy, T, Hemmings, P, and Longworth, S. Techniques used in the GEM code for Monte Carlo neutronics calculations in reactors and other systems of complex geometry. In Proceedings Conference Applications of Computing Methods to Reactor Problems, page 557, 1965.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
