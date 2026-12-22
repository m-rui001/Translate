// 第 29 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(29, [混合光线追踪与图像空间折射])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Daniel Parhizgar、Marcus Svensson　Avalanche Studios
]
#heading(level: 2)[摘要]
随着近期内联光线追踪（inline ray tracing）的发布，可以在像素着色器内部遍历并登记光线命中。这便于把光线追踪集成进已有的光栅化算法，并可能改进其局限。图像空间折射就是这类光栅化算法之一，用于实时近似折射；其局限在于，穿过包含两个以上表面层的凹物体时折射可能极不准确。本章把图像空间折射与内联光线追踪结合成混合方法，克服该局限并生成更真实的折射。结果更接近完全光线追踪的图像，但使用更少光线：用图像空间折射替代部分光线，使混合方法相比纯光线追踪折射提升渲染速度。

#heading(level: 2)[29.1　引言]
用图像空间方法实时模拟穿过两个表面的折射最早由 Wyman \[6\] 提出。这种在光栅化器中计算折射的方法可产生接近光线追踪的结果，但仅限于含两个深度层的封闭表面。此后 Wyman \[7\] 提出与背景几何体正确求交的方法，Davis 与 Wyman \[2\] 给出全内反射现象的解决方案。Krüger 等人 \[4\] 建议用深度剥离（depth peeling）\[3\] 把多个层提取到深度缓冲，从而处理两个以上深度层的折射，但该工作在图像空间折射语境下未得到广泛评估；他们还包含用下一深度层查找计算光线交点以减少纹理访问的优化。遗憾的是，用于折射时，该简化在某些凹物体（如甜甜圈 \[1\]）上不能正常工作。随着 DirectX Raytracing（DXR）Tier 1.1 引入内联光线追踪，可在像素着色器内为小任务启动光线追踪，从而把光线追踪实现进任何现有基于光栅化的算法（如图像空间折射），并可能消除其部分局限。本章提出把图像空间折射与内联光线追踪结合的混合折射方法，用于快速逼真地计算穿过折射物体的折射；它可处理超过两个深度层的折射（纯图像空间折射不支持）。折射在像素着色器内与内联光线追踪一起计算。相比纯光线追踪折射，混合方法通过减少解析折射所需光线数，实现更快渲染且视觉结果接近（图 29-1）。


#heading(level: 2)[29.2　图像空间折射]
29.2　图像空间折射

#fig([图 29-1], [(a–c) 光线追踪折射、(d) 图像空间折射与 (e–f) 带后置\/前置光线的混合折射的对比。使用光线追踪折射时，本案例中解析玻璃折射需要三条光线；我们的混合方法用两条前置光线……], image("../figures/ch29_fig01.png", width: 12.05cm))
#note([结果与三条射线的光追视觉相似。])
近似出 P2 后，将其投影到背面法线纹理采样法线 n2；再次调用 refract()（这次用 n2 与 t1）得到物体背面表面层处的第二次折射方向 t2，再用 t2 采样环境纹理取最终颜色。这样即在不追踪光线的情况下近似穿过物体两个深度层的折射（图 29-2）。

#heading(level: 2)[29.3　混合折射]
29.3　混合折射

#fig([图 29-2], [像素着色器中已知每像素的入射向量 v、法线 n1 与位置 P1，可算出透射\/折射向量 t1。未知的位置 P2 与法线 n2 通过把 t1 投影到背面……获得。], image("../figures/ch29_fig02.png", width: 11.98cm))
#note([表面纹理;计算后即可执行第二次折射 \[6\]。])
#heading(level: 3)[29.3.1　带预射线的混合折射]
29.3.1　带前置光线的混合折射：使用前置光线时，先用 HLSL 函数 refract(v1, n1, η) 算出第一折射方向 t1，然后在图像空间方法中加入光线追踪折射：开始用光线追踪计算用户定义的固定次数折射事件；光线追踪部分完成后，最后一次折射事件用图像空间方法执行。最后一条光线的命中位置 Pi 投影到背面深度纹理，最后折射距离 d 近似为 Pi 处深度值与 Pi 像素位置对应背面深度纹理值之差。末尾的图像空间折射只计一次折射事件，但发生在物体背面表面，跳过剩余中间层。因此，即使所处理的折射次数不足以用纯光线追踪到达背面，结果折射仍包含背面表面细节。

#heading(level: 3)[29.3.2　带后射线的混合折射]
29.3.2　带后置光线的混合折射：后置光线方法先做图像空间折射、后做光线追踪。此时图像空间方法用于计算穿过物体第二表面层（而非前置光线所用的最后一层\/背面）的折射，因此法线与深度纹理存储第二表面层而非背面层。要把第二层的深度与法线渲染进纹理，只需用正面剔除（而非前置光线的反转深度测试）。

对象,而非预射线使用的最后一层(对象背面)。

#heading(level: 3)[29.3.3　预射线与后射线比较]
29.3.3　前置与后置光线对比：使用后置光线时，图像空间折射的任何不准确发生得更早，因此更可能在最终图像中导致视觉伪影。由于纹理存的是第二层深度与法线，若光线追踪折射不足以到达背面，结果折射可能缺少背面表面细节——这发生在后置光线太少时。后置光线的另一潜在伪影是：图像空间投影本应结束在背面表面，但该位置采样到的却是第二层法线纹理，造成错误折射。这些不准确程度取决于物体形状与视角。两种方案都能处理每像素固定次数的折射事件；若某些像素需要更少折射事件，前置方案会跳过图像空间折射计算，后置方案会跳过部分光线计算，因此后置方案可为某些像素进一步减少光线遍历计算、渲染更快，在某些情况下更有利。多数图形应用中，只要有某种合理的折射畸变，就足以产生可信结果，因此后置方案的不准确未必是重要问题——许多情况下很难判断物理准确的折射应是什么样。它仍能处理穿过多表面的折射，保真度优于纯图像空间折射。

#heading(level: 2)[29.4　实现]
29.4　实现

```
  float3 HybridRefractPreRays() {
    float3 V = FragmentWorldPos - CameraPos;
    float3 P1 = FragmentWorldPos;
    float3 N1 = SurfaceNormal;
    // Ratio between indices of refraction
    float refr_ratio = index_air/index_glass;
    float3 T1 = refract(normalize(V), normalize(N1), refr_ratio);
```
第一次折射后（前置光线选项），开始固定递归深度的光线追踪折射，此处使用内联光线追踪。内联光线追踪的文档与代码示例见 DXR Functional Spec 的 GitHub 页面 \[5\]。

```
    RayQuery<RAY_FLAG_CULL_NON_OPAQUE |
          RAY_FLAG_SKIP_PROCEDURAL_PRIMITIVES > rq;

    RayDesc ray;
    ray.Origin = P1;
    ray.Direction = T1;
    ray.TMin = 0.001;
    ray.TMax = 100;

    for (int i = 0; i <= max_depth; ++i)
    {
     rq.TraceRayInline(AccelerationStructure , 0, ~0, ray);
     rq.Proceed();

     if (rq.CommittedStatus() == COMMITTED_TRIANGLE_HIT)
     {
       RayInfo ray_info =
           RayInstancesBuffer[rq.CommittedInstanceID()];

       if (Refractive surface was hit)
       {
        float3 normal = CalculateSurfaceNormal(
                      ray_info,
                      rq.CommittedTriangleBarycentrics(),
                      rq.CommittedPrimitiveIndex(),
                      rq.CommittedObjectToWorld3x4()
                    );

        float3 hit_position = ray.Origin + normalize(ray.Direction)*rq.
            CommittedRayT();
        if(Final backfacing surface was hit)
        {
          float3 dir = refract(normalize(ray.Direction), normalize(-normal),
              index_glass/index_air);
          dir = CheckForTotalInternalReflection();
          float3 color = ProjectToColorTexture(hit_position + dir);
          return color;
        }

        if (dot(normalize(normal), normalize(ray.Direction)) < 0)
        {
          refr_ratio = index_air/index_glass;
        }
```
```
          else
          {
           // A backfacing surface has been hit;
           // normal and refr_ratio have to adjust.
           normal *= -1;
           refr_ratio = index_glass/index_air;
          }


          RayDesc newRay;
          newRay.Direction = refract(normalize(ray.Direction), normalize(
             normal), refr_ratio);
          // Check for total internal reflection.
          if (abs(newRay.Direction) < 1e-6)
          {
           newRay.Direction = reflect(normalize(ray.Direction), normal);
          }

          newRay.Origin = hit_position;
          newRay.TMin = 0.001;
          newRay.TMax = 100;

          ray = newRay;
          continue;
        }
        else
        {
          // A non-refractive surface has been hit.
          // Sample the resulting color from the environment map.
          float3 hit_position = ray.Origin + ray.Direction*rq.CommittedRayT();
          return ProjectToColorTexture(hit_position);
        }
       }
       else if (rq.CommittedStatus() == COMMITTED_NOTHING)
       {
        // Miss shader
        return ProjectToColorTexture(ray.Origin);
       }
     }
```
光线追踪部分完成后，计算距离 d̃，并把当前光线位置投影到背面法线纹理以计算最终折射。下方代码第 93 行的 if 语句检查最后一条光线是否结束在物体背面表面——只需比较 |d̃| 与零（或小 epsilon）。若最后一条光线已在背面，说明前置光线已完全解析折射，无须图像空间折射步骤。

```
     float uv = ConvertToUV(ray.Origin);
     float3 back_pos = BackFacingPosTexture.Sample(uv);
     float d = distance(back_pos, ray.Origin); // Compute distance d.
     float3 T2 = ray.Direction;
     float3 P2 = ray.Origin;
```
```

    if(abs(d) > 1e-6)
    {
     P2 = ray.Origin + d * ray.Direction;
     // Project and sample N2.
     float3 N2 = ProjectToBackFacingNormalTexture(P2);

     refr_ratio = index_glass/index_air; // Swap indices of refraction.
     T2 = refract(normalize(ray.Direction), normalize(-N2), refr_ratio);

     // Check for total internal reflection.
     if (abs(T2) < 1e-6)
     {
       T2 = reflect(normalize(ray.Direction), normalize(-N2));
     }
    }

    float3 P3 = P2 + T2;
    float color = ProjectToColorTexture(P3);
    return color;
  }
```
后置光线选项的实现类似，主要区别是先做图像空间折射而非光线追踪；此外无法检查图像空间折射是否结束在背面表面，因此后置选项至少总会计算一条光线。

```
  void HybridRefractPostRays()
  {
     // Perform image-space refraction first.
     // Store resulting position and direction in a structure.
     RayDesc ray = ImageSpaceRefract();
     // Use that structure as the starting point for ray traced refractions.
     RayTraceRefract(ray);
  }
```
#heading(level: 2)[29.5　结果]
29.5　结果

#fig([图 29-3], [(a–c) 光线追踪折射、(d) 图像空间折射、(e,f,h,i) 带后置与前置光线的混合折射，以及 (g) 用光线追踪完全解析每像素折射所需光线数的可视化。], image("../figures/ch29_fig03.png", width: 14.50cm))
两条前置光线的混合折射（图 29-1f）与每像素三条光线的光线追踪（图 29-1c）视觉上难以区分，但渲染时间更短；两条后置光线的混合折射进一步缩短渲染时间（图 29-1e），但玻璃边缘附近有轻微视觉差异。

图 29-3 给出穿过带薄表面与中空内部的修改版 Utah 茶壶模型的折射。同样，后置光线选项渲染更快。不过后置选项在茶壶部分区域（盖子、轮廓附近、壶嘴与壶身连接处）缺少细节或显著偏离纯光线追踪（图 29-3e、h）。带前置光线的混合折射即使光线太少也总包含背面表面折射细节，例如图 29-3f 中可见的柄与壶身连接部分。如预期，使用更多光线（图 29-3i）结果更接近纯光线追踪。虽然后置与前置两种混合选项都比纯光线追踪快，但随固定前置光线数增加，前置选项的速度优势会减小——因为越来越多像素在图像空间折射步骤前就已解析折射，从而跳过图像空间折射。后置选项则无论固定后置光线数多少总会执行图像空间折射，因此随光线数增加仍保持速度优势。图像空间折射方法不需任何光线追踪，渲染时间仅为其他方法的一小部分，但不能正确处理穿过多层的折射（图 29-1d、29-3d）：玻璃与茶壶上的折射与其他所有方法完全不同。

#heading(level: 2)[29.6　结论]
29.6　结论

#heading(level: 2)[致谢]
致谢：特别感谢 Cem Yuksel 对实现提出的反馈与改进建议以及提供 Utah 茶壶模型，感谢 Marcus Svensson 的项目指导与帮助，感谢 Johan Pauli 把三维模型导入 APEX 引擎，感谢 Avalanche Studios 提供设备。本工作完成于 Avalanche Studios 的 APEX 引擎。

#heading(level: 2)[参考文献]
#refentry("[1]", [Chi, M.-T., Wang, S.-H., and Hu, C.-C. Real-time multiple refraction by using image-space technology. Journal of Information Science and Engineering, 32:625–641, May 2016.])
#refentry("[2]", [Davis, S. T. and Wyman, C. Interactive refractions with total internal reflection. In Proceedings of Graphics Interface 2007, pages 185–190, 2007. DOI: 10.1145\/1268517.1268548.])
#refentry("[3]", [Everitt, C. Interactive order-independent transparency. Technical report, NVIDIA, 2001. https:\/\/www.nvidia.com\/en-us\/drivers\/Interactive-Order-Transparency\/.])
#refentry("[4]", [Krüger, J., Bürger, K., and Westermann, R. Interactive screen-space accurate photon tracing on GPUs. In 17th Eurographics Symposium on Rendering, pages 319–329, 2006. DOI: 10.2312\/EGWR\/EGSR06\/319-329.])
#refentry("[5]", [Microsoft, Patel, A., and Hargreaves, S. DirectX Raytracing (DXR) functional spec. https:\/\/github.com\/microsoft\/DirectX- Specs\/blob\/2f0ec17689d51d8dfc36c1eff690a1d87110b3fc\/d3d\/Raytracing.md\#inline- raytracing, 2020. Accessed July 7, 2020.])
#refentry("[6]", [Wyman, C. An approximate image-space approach for interactive refraction. ACM Transactions on Graphics, 24(3):1050–1053, July 2005. DOI: 10.1145\/1073204.1073310.])
#refentry("[7]", [Wyman, C. Interactive image-space refraction of nearby geometry. In Proceedings of the 3rd International Conference on Computer Graphics and Interactive Techniques in Australasia and South East Asia, pages 205–211, 2005. DOI: 10.1145\/1101389.1101431.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
