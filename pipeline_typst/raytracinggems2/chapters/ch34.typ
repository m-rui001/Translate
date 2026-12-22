// 第 34 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(34, [提高求交程序中的数值精度])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Ingo Wald　NVIDIA
]
#heading(level: 2)[摘要]
本章介绍一种实用且适用广泛的提高光线\/图元求交测试数值稳定性的技术。该技术并不新颖，但文献中鲜有清晰描述，因此许多从业者并不了解——本章正试图弥补这一点。

#heading(level: 2)[34.1　问题]
科学计算通常依赖双精度浮点，但图形学出于性能考虑通常使用单精度浮点。单精度对图元坐标、光线原点与方向、重心坐标、颜色等多数内容已足够。然而在光线追踪中，单精度经常出问题的一个领域是用户求交程序，尤其当被求交的图元相对其尺寸离光线原点很远时。这类情形常在计算求交结果和\/或命中距离时产生数值精度误差，造成看起来像图像中心周围同心圆环的伪影（这种同心环通常是此类问题的明显征兆）。求交测试的数值稳定性问题此前已有两章讨论：Wächter 与 Binder \[2\] 以及 Haines 等人 \[1\]，分别针对三角形和球体且效果良好，但未必通用。本章介绍一种完全正交的方法：易于应用，适用于几乎所有求交程序。尽管毫不新颖（作者知道多位从业者先前已使用），但其知名度似乎远不及其通用性应得。

#heading(level: 2)[34.2　方法]
34.2　方法

原点 o′=o+t\_approx d,射线区间相应调整为 \[t′min,t′max\]=\[tmin−t\_approx,…\]。

#heading(level: 3)[34.2.1　实现说明]
34.2.1　实现说明：实现同样简单：给定已有求交程序 #h(0pt, weak: true);intersect\_naive#h(0pt, weak: true);(ray, prim)，只需补充第二个求交程序，临时平移光线原点、调用原程序，再重新调整命中距离：

```
    bool intersect_naive(Prim prim, Ray ray, Hit hit)
    { ... /* arbitrary intersection program */ ... }

    bool intersect_improved(Sphere sphere, Ray ray, Hit hit)
    {
     // Compute _any_ approximate distance.
     float tApprox = /* any approximate distance to prim */...;
     // ``Temporarily'' shift the ray origin closer to the object.
     float3 shiftedOrigin = ray.direction + tApprox*ray.direction;
     Ray shiftedRay(shiftedOrigin , ray.direction,
                ray.tMin - tApprox, ray.tMax - tApprox);
     // Call naive test with the shifted ray.
     if (!sphereTest_naive(sphere,shiftedRay,hit))
       return false;
     // Shift the computed hit point back.
     // In OptiX: optixReportIntersection(hit.t+tApprox)
     hit.t += tApprox;
     return true;
    }
```
为展示该技巧的有效性，图 34-1（取自 \[3\]）给出其应用于光线\/曲线求交的示例：不平移原点时，曲线求交精度迅速下降，因为曲线半径项相对原点-曲线距离项灭绝，导致部分曲线漏检、另一些报告假阳性，且求交距离很不准确，进而产生错误的次级光线。

#fig([图 34-1], [本章技术在 \[3\] 光线\/曲线求交器上的效果。左：用原始光线求交，结果很不准确。右：使用本章技术、其余不变的求交测试。], image("../figures/ch34_fig01.png", width: 11.98cm))
#heading(level: 3)[34.2.2　选择哪个距离?]
34.2.2　选择哪个距离？我们尚未多说 t\_approx 应取什么。事实上它并不太重要，只要它能减小原点到物体距离项的量级：例如对球体、圆柱、圆环等，明显候选是到物体中心的距离；对任意含控制点的物体，到任一控制点的距离即可；对含包围盒计算与测试的代码，到该包围盒的距离是好候选；更一般地，若能获得包围体层次遍历器到包含图元的叶节点的距离（或使用了任何提前退出的包围盒测试），到该包围体的距离是极佳选择。在 OptiX 或 DirectX Raytracing 中，到包围盒的距离尚未暴露给求交程序，但若将来暴露，会是好候选。

#heading(level: 3)[34.2.3　局限与陷阱]
34.2.3　局限与陷阱：该技术的主要优势是适用性广，但并非万能：它不能解决所有数值精度问题，也不应成为不使用更好数值技术（在可用处）的借口（见 Haines 等人 \[1\] 与 Wächter、Binder \[2\]）。

一个可能的陷阱：图元远离光线原点时，几乎也远离坐标系原点——此时把大的图元绝对坐标与更小的图元值（边长、半径等）组合的项之间仍可能发生灭绝。有趣的是，只要求交测试先把图元平移到以光线原点为中心的坐标系中，该技巧往往仍有效。许多图元测试出于性能已这样做（原点在 (0,0,0) 可简化许多项，使求交更廉价），未这样做的测试则可能需另行处理。34.2.4 小结：我们讨论了一种减少任意光线求交中浮点灭绝效应的简单技巧，应用极简单、计算代价几乎为零，据作者经验已证明对球体、圆柱、管、曲线等效果良好。它不能解决所有问题，但作者认为每个光线追踪从业者至少应了解这一技巧。

#heading(level: 2)[致谢]
致谢：作者最早从 Johannes Günther 处学到该技术，他在 OSPRay 系统中用它改进多种图元求交测试。图 34-1 的图像由 Nate Morrical 与 Stefan Zellmann 协助制作，数据由 Blender Foundation 提供。

#heading(level: 2)[参考文献]
#refentry("[1]", [Haines, E., Günther, J., and Akenine-Möller, T. Precision improvements for ray\/sphere intersection. In E. Haines and T. A. Möller, editors, Ray Tracing Gems, chapter 7, pages 86–94. Apress, 2019.])
#refentry("[2]", [Wächter, C. and Binder, N. A fast and robust method for avoiding self-intersection. In E. Haines and T. A. Möller, editors, Ray Tracing Gems, chapter 6, pages 77–85. Apress, 2019.])
#refentry("[3]", [Wald, I., Morrical, N., Zellmann, S., Ma, L., Usher, W., Huang, T., and Pascucci, V. Using hardware ray transforms to accelerate ray\/primitive intersections for long, thin primitive types. Proceedings of the ACM on Computer Graphics and Interactive Techniques, 3(2):17:1–17:16, 2020. DOI: 10.1145\/3406179.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
