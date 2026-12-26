// 第 20 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(20, [多重重要性采样 101])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Anders Lindqvist　NVIDIA
]
#heading(level: 2)[摘要]
我们介绍多重重要性采样（MIS）的基础。这是一种著名算法，通过组合多种采样策略，可显著降低路径追踪器中的噪声。我们在直接光照采样的语境下引入 MIS，并展示它在路径追踪器中的工作方式。假定读者已实现过简单路径追踪器并希望改进它。

#heading(level: 2)[20.1　直接光照估计]
聚焦路径追踪器中的直接光照问题，内容深受 Veach 博士论文 \[4\] 启发。问题陈述为：给定带法线 n 与材质的表面点 P，我们想估计沿方向 ωo 反射的直接光照。我们用代码说明所有概念，所估计的直接光积分为 $"Lr"(P, ω_o) = ∫_(Ω) "Le"(r(P, ω_i), –ω_i) f(P, ω_o, ω_i)(n  ·  ω_i) d ω_i$，　(20.1)　其中 r 是向场景发射光线并取第一个可见表面的光线追踪函数（若有），Le 是表面点的发射颜色，f 是描述表面如何反射光线的双向反射分布（BRDF）；积分在法线周围半球 Ω 上所有入射方向 ωi 上（光源来自的方向）。这里“估计”是蒙特卡洛意义上的：我们希望能对多个此类估计取平均以得到更好估计。初步的路径追踪器很可能采用两种直接光照处理技术之一：材质采样或光源采样。我们分别介绍并讨论其优缺点。虽然示例只谈发射表面，但同样适用于天空穹顶或天窗。

#align(center, image("../figures/ch20_eq01.png", width: 5.21cm))


#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 20-1　用余弦半球采样计算直接光照。]
```
  vec3 direct_cos(vec3 P, vec3 n, vec3 wo, Material m) {
    vec3 wi = random_cosine_hemisphere(n);
    float pdf = dot(wi, n)/PI;
    Intersect i = intersect(P, wi);
    if (!i.hit) return vec3(0.0);
    vec3 brdf = evaluate_material(m, n, wo, wi);
    vec3 Le = evaluate_emissive(i, wi);
    return brdf*dot(wi, n)*Le/pdf;
  }
```

#heading(level: 3)[20.1.1　余弦半球采样]
从更基本的采样变体开始。余弦半球采样选择样本时不利用材质或光源信息，只按式 20.1 中的 n · ωi 项采样。以在半球上非均匀的方式选择方向称为重要性采样，蒙特卡洛积分框架直接支持它。清单 20-1 的代码向场景射出一条光线并给出一个估计。由于这是第一个蒙特卡洛积分器，我们给出对给定表面点 P、法线 n 与材质 mat 使用 N 个样本的完整求值。

```
  vec3 estimate = vec3(0.0);
  for (int i=0; i<N; i++) {
    estimate += direct_cos(P, n, mat);
  }
  estimate /= N;
```
转到完整路径追踪时，每个样本会使用不同表面点以获得抗锯齿，但估计积分的原理相同。注意清单 20-1 中两个点积会相消，且由于只在法线周围半球生成方向，无须钳制点积。

#heading(level: 3)[20.1.2　材质采样]
材质采样按与 f(P, ωo, ωi)(n · ωi) 成比例的概率选择方向，如清单 20-2 所示。对完全漫反射材质，这恰与余弦半球采样相同；对更有光泽的材质，意味着更常选择接近反射方向的方向。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 20-2　用材质采样计算直接光照。]
```
    vec3 direct_mat(vec3 P, vec3 n, vec3 wo, Material m) {
     vec3 wi;
     float pdf;
     if (!sample_material(m, n, wo, &wi, &pdf)) {
       return vec3(0.0);
     }
     Intersect i = intersect(P, wi);
     if (!i.hit) return vec3(0.0);
     vec3 brdf = evaluate_material(m, n, wo, wi);
     vec3 Le = evaluate_emissive(i, wi);
     return brdf*dot(wi, n)*Le/pdf;
    }
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 20-3　用光源采样计算直接光照。]
```
    float geom_fact_sa(vec3 P, vec3 P_surf, vec3 n_surf) {
     vec3 dir = normalize(P_surf - P);
     float dist2 = distance_squared(P, P_surf);
     return abs(-dot(n_surf, dir)) / dist2;
    }

    vec3 direct_light(vec3 P, vec3 n, vec3 wo, Material m) {
     float pdf;
     vec3 l_pos, l_nor, Le;
     if (!sample_lights(P, n, &l_pos, &l_nor, &Le, &pdf)) {
       return vec3(0.0);
     }
     float G = geom_fact_sa(P, l_pos, l_nor);
     vec3 wi = normalize(l_pos - P);
     vec3 brdf = evaluate_material(m, n, wo, wi);
     return brdf*G*clamped_dot(n, wi)*Le/pdf;
    }
```
对漫反射材质,这正是余弦半球采样所做;对更有光泽的……

#heading(level: 3)[20.1.3　光源采样]
光源采样在光源自身上选位置；这与余弦半球采样或材质采样不同（后者不使用任何场景信息，除材质采样使用表面法线与材质外）。清单 20-3 中对光源的采样选择场景表面上的点。为与式 20.1 兼容，必须乘上几何因子 G \[4, 式 8.3\]，对实现过实时光源的读者可能很熟悉。它考虑这样一个事实：若在表面上选点，必须考虑衰减，远处点应更暗；而按方向采样（余弦半球与材质采样）时没有这项，因为远处物体以更低概率被击中已隐含其中。清单 20-3 末尾出现了因子 G。若有什么遮挡发射表面（另一表面，无论发射与否），$"sample"_("light")$ 返回 false，贡献为零。注意与 Veach 不同，我们没有把 dot(n, wi) 纳入 G，这体现在函数名 $"geom"_("fact", "sa")$ 中。当场景中所有光源都是球或四边形时，$"sample"_("lights")$ 的初步实现类似清单 20-4。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 20-4　采样光源。]
```
  bool sample_lights(vec3 P, vec3 n, vec3 *P_out, vec3 *n_out,
    vec3 *Le_out, float *pdf_out)
  {
    int chosen_light = floor(uniform()*NUM_LIGHTS);
    vec3 l_pos, l_nor;
    float p = 1.0 / NUM_LIGHTS;
    Object l = objects[chosen_light];

    if (l.type == GeometryType::Sphere) {
     float r = l.size.x;
     // Choose a normal on the side of the sphere visible to P.
     l_nor = random_hemisphere(P-l.pos);
     l_pos = l.pos + l_nor * r;
     float area_half_sphere = 2.0*PI*r*r;
     p /= area_half_sphere;
    } else if (l.type == GeometryType::Quad) {
     l_pos = l.pos + random_quad(l.normal, l.size);
     l_nor = l.normal;
     float area = l.size.x*l.size.y;
     p /= area;
    }

    bool vis = dot(P-l_pos, l_nor) > 0.0; // Light front side
    vis &= dot(P-l_pos, n) < 0.0; // Behind the surface at P
    // Shadow ray
    vis &= intersect_visibility(safe(P, n), safe(l_pos, l_nor));

    *P_out = l_pos;
    *n_out = l_nor;
    *pdf_out = p;
    *Le_out = vis ? l.material.emissive : vec3(0.0);
    return vis;
  }
```

#fig([图 20-1], [场景描述(左上)、余弦半球采样(右上)、材质采样……], image("../figures/ch20_fig02.png", width: 11.98cm))
#note([也一并显示;材质采样最好地捕捉最右半球发光球的锐利反射;光源采样噪声小得多但在左侧发光四边形附近吃力;所有图样本数相同。])
safe 函数按法线偏移位置，使其移出自相交。

#heading(level: 3)[20.1.4　选择技术]
光源采样对漫反射表面场景表现很好，但对光泽材质较差。若 BRDF 只在半球一小块区域接收入射光，光源采样不太可能选到该区域内的方向；当发射表面离采样位置非常近时，光源采样也吃力——图 20-1 中发射四边形底部可见噪声。当表面高反射且光源大而容易击中时，材质采样效果最好；图 20-1 中只有材质采样能找到低粗糙度反射半球上的发射表面。选错策略就会受到噪声惩罚：这是因为只有以极低概率才能以与 BRDF 相关的方向找到光源，而一旦找到，又因除以极低概率而大幅放大贡献。我们可以尝试根据表面粗糙度选择技术，但这很容易出错，因为最优选择还取决于发射表面的尺寸与距离；逐场景调阈值从不轻松，这里甚至可能要更细粒度地调。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 20-5　两种技术的平衡启发式。]
```
  float balance_heuristic(float pdf, float pdf_other) {
    return pdf / (pdf + pdf_other);
  }
```
20.1.5　多重重要性采样

#heading(level: 3)[20.1.5　多重重要性采样]
先考虑若用每种技术各渲染一张图像再均匀混合会怎样：对于一种技术好、另一种很差的像素，坏图像中的噪声并没有无噪声图像来“遮蔽”，噪声仍在，只是被好图像略微淡化。如上一节所述，即使对单个表面点也不存在最优策略——半球不同部位的选择各不相同！Veach 论文 \[4\] 第 9 章给出了更好的方法：用多重重要性采样组合多种技术。思路是每当我们想估计直接光照时，就使用所有技术！假定所有技术都能生成一个表面点并给出选中该表面点的概率。用 MIS 让每种技术各生成一个表面点，然后比较生成该点的概率与其他技术生成同一点的概率；若其他技术能以更高概率生成该点，就让它们处理大部分（甚至全部）。为确定每样本每技术的权重，需要某种启发式。Veach 提出了称为平衡启发式的方案，并证明它接近最优，见清单 20-5。

把材质采样与光源采样的概率代入……

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 20-6　使用 MIS 的直接光照。]
```
    vec3 direct_mis(vec3 P, vec3 n, vec3 wo, Material m) {
     vec3 result = vec3(0.0);
     vec3 Le, m_wi, l_pos, l_nor;
     float l_pdf, m_pdf;
     // Light sampling
     if (sample_lights(P, n, &l_pos, &l_nor, &Le, &l_pdf)) {
       vec3 l_wi = normalize(l_pos - P);
       float G=geom_fact_sa(P, l_pos, l_nor);
       float m_pdf=sample_material_pdf(m, n, wo, l_wi);
       float mis_weight=balance_heuristic(l_pdf, m_pdf*G);
       vec3 brdf=evaluate_material(m, n, wo, l_wi);
       result+=brdf*mis_weight*G*clamped_dot(n, l_wi)*Le/l_pdf;
     }
     // Material sampling
     if (sample_material(m, n, wo, &m_wi, &m_pdf)) {
       Intersect i = intersect(P, m_wi);
       if (i.hit && i.mat.is_emissive) {
        float G=geom_fact_sa(P, i.pos, i.nor);
        float light_pdf=sample_lights_pdf(P, n, i);
        float mis_weight=balance_heuristic(m_pdf*G, light_pdf);
        vec3 brdf=evaluate_material(m, n, wo, m_wi);
        vec3 Le=evaluate_emissive(i, m_wi);
        result+=brdf*dot(m_wi, n)*mis_weight*Le/m_pdf;
       }
     }
     return result;
    }
The function sample_lights_pdf in Listing 20-7 says at what probability the
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 20-7　采样光源 PDF。]
```
    float sample_lights_pdf(vec3 P, vec3 n, Intersect emissive_surface) {
     Object object = objects[emissive_surface.object_index];
     if (!object.material.is_emissive) return 0.0;
     float p = 1.0/NUM_LIGHTS;
     if (object.type == GeometryType::Sphere) {
       float r = object.size.x;
       float area_half_sphere = 2.0*PI*r*r;
       p /= area_half_sphere;
     } else if (object.type == GeometryType::Quad) {
       float area_quad = object.size.x * object.size.y;
       p /= area_quad;
     }
     return p;
    }
```


#fig([图 20-2], [MIS(左)与 MIS 权重(右);红色表示材质采样权重更大。], image("../figures/ch20_fig03.png", width: 11.98cm))
把材质采样与光源采样的概率代入平衡启发式，即可确定权重——差不多。首先需要让材质采样也生成表面点：材质采样生成方向，把光线射入场景即可得到表面点与法线……

#fig([图 20-3], [材质采样贡献(左)与光源采样贡献(右)。], image("../figures/ch20_fig04.png", width: 11.98cm))

#heading(level: 2)[20.2　带 MIS 的路径追踪器]
现在把一切组合成完整路径追踪器！假定你已写过路径追踪器，因此主要在清单 20-8 中加入直接光的 MIS。吞吐量 tp 表示未来贡献应如何加权；若路径遇到暗材质，弹射后 tp 会降低。图 20-4 对比了光源采样与 MIS 的结果。由于可以复用材质采样光线的场景求交来做弹射光照，相比只用光源采样的路径追踪器，唯一主要额外工作是调用 $"sample"_("lights", "pdf")$，且仅当弹射光落在发射表面时才调用。因此运气好的话，你的路径追踪器几乎可免费获得 MIS！

#heading(level: 2)[20.3　结语与延伸阅读]
20.3　结语与延伸阅读

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 20-8　（代码清单 20-8）]
```
  vec3 pathtrace_mis(vec3 P, vec3 n, vec3 wo, Material m) {
    vec3 result = vec3(0), tp = vec3(1);
    while (true) {
     vec3 Le, m_wi, l_pos, l_nor;
     float l_pdf, m_pdf;
     // Light sampling
     if (sample_lights(P, n, &l_pos, &l_nor, &Le, &l_pdf)) {
       vec3 l_wi = normalize(l_pos - P);
       float G=geom_fact_sa(P, l_pos, l_nor);
       float m_pdf=sample_material_pdf(m, n, wo, l_wi);
       float mis_weight=balance_heuristic(l_pdf, m_pdf*G);
       vec3 brdf=evaluate_material(m, n, wo, l_wi);
       result+=tp*brdf*G*clamped_dot(n, l_wi)*mis_weight*Le/l_pdf;
     }
     // For material sampling and bounce
     if (!sample_material(m, n, wo, &m_wi, &m_pdf)) {
       break;
     }
     Intersect i = intersect(safe(P, n), m_wi);
     if (!i.hit) {
       break; // Missed scene
     }
     tp*=evaluate_material(m, n, wo, m_wi)*dot(m_wi, n)/m_pdf;
     if (i.mat.is_emissive) {
       float G = geom_fact_sa(P, i.pos, i.nor);
       float light_pdf=sample_lights_pdf(P, n, i);
       float mis_weight=balance_heuristic(m_pdf*G, light_pdf);
       vec3 Le = evaluate_emissive(i, m_wi);
       result+=tp*mis_weight*Le;
       break; // Our emissive surface doesn't bounce.
     }

     if (russian_roulette(&tp)) break;

     // Update state for next bounce; tp captures material and pdf.
     P = i.pos;
     n = i.nor;
     wo = -m_wi;
     m = i.mat;
    }
    return result;
  }
```
#fig([图 20-4], [用光源采样(左)与 MIS(右)的路径追踪。], image("../figures/ch20_fig05.png", width: 11.98cm))
本章讨论了用 MIS 处理直接光照，但它也可组合多种弹射光照方式，或平衡不同体积光照技术。只要你有多种各有优劣但能良好协作的技术，它就是可用的工具！Veach 博士论文 \[4\] 很好地解释了这些概念。Kondapaneni 等人 \[1\] 证明若允许负 MIS 权重可改进平衡启发式；Shirley 等人 \[3\] 展示如何为多种单光源设计更好的光源采样策略；Moreau 与 Clarberg \[2\] 给出了支持多光源场景的系统。

#heading(level: 2)[致谢]
感谢编辑 Thomas Müller 的详尽意见、数学帮助及反射材质模型源代码；感谢 Alex Evans 阅读并评论草稿；最后感谢 Petrik Clarberg 讨论如何最好地呈现本主题。

#heading(level: 2)[参考文献]
#refentry("[1]", [Kondapaneni, I., Vévoda, P., Grittmann, P., Skřivan, T., Slusallek, P., and Křivánek, J. Optimal multiple importance sampling. ACM Transactions on Graphics (Proceedings of SIGGRAPH 2019), 38(4):37:1–37:14, July 2019. DOI: 10.1145\/3306346.3323009.])
#refentry("[2]", [Moreau, P. and Clarberg, P. Importance sampling of many lights on the GPU. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, chapter 18. Apress, 2019. http:\/\/raytracinggems.com.])
#refentry("[3]", [Shirley, P., Wang, C., and Zimmerman, K. Monte Carlo techniques for direct lighting calculations. ACM Transactions on Graphics, 15(1):1–36, Jan. 1996. DOI: 10.1145\/226150.226151.])
#refentry("[4]", [Veach, E. Robust Monte Carlo Methods for Light Transport Simulation. PhD thesis, Stanford University, 1997.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
