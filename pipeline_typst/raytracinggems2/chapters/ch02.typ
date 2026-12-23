// 第 2 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(2, [射线与轴对齐包围盒求交])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Peter Shirley、Ingo Wald、Adam Marrs　NVIDIA
]
#heading(level: 2)[摘要]
平板测试（slabs test）是判断一条光线是否击中轴对齐包围盒（包围某个区域的轴对齐三维矩形）的主流方法。这种算法有一种格外简洁的编码方式，虽被广泛采用，却在文献中鲜有专门阐述，本章即对此进行介绍。

#heading(level: 2)[2.1　方法]
尽管大多数求交测试都会找出光线击中物体的位置，并给出表面法线、材质属性等信息，但对于光线追踪加速结构而言，我们往往只需知道光线是否击中某个包围物体。最常见的包围物体是轴对齐包围盒（AABB），即矩形的三维类比。人们为此设计过大量不同的测试方法，但主流方法仍是 Kay 与 Kajiya \[2\] 的平板测试。该算法取一条由原点 o 与方向 v 定义的光线 p(t) = o + t \* v，通过计算光线与三个“平板”的交点，并判断光线是否同时落在三个平板的区间内，从而确定光线是否击中角点为 p0 与 p1 的轴对齐包围盒。

如果三个区间存在重叠，t 值就表明光线位于包围盒内部，因此“是否存在重叠？”的测试等价于“光线是否击中？”的测试。以区间重叠来表述该测试的一个好处在于：多数光线追踪器都维护一个有效命中距离区间 $[t_("start"), t_("finish")]$，它可以直接并入平板测试中。几乎所有平板测试实现都遵循同一模式，仅在细节上有所不同。正如 Majercik 等人 \[4\] 所述，许多实践者 \[1, 3\] 发现可以用向量语法自然而紧凑地表达平板算法。我们在此给出一个版本，其中把 t 区间作为第四个区间重叠测试。

```
  // boxLower and boxUpper are the minimum and maximum box
  // corners; the interval [rayTmin,rayTmax] is the interval of
  // the t-values on the ray that count as a hit; invRayDir
  // is (1/vx,1/vy,1/vz), where v is the ray direction.
  bool slabsBoxTest(/* box to test ray against */
                vec3 p0, vec3 p1,
                /* the ray to test against the box */
                vec3 rayOrigin, vec3 invRayDir,
                real rayTmin, real rayTmax)
  {
    // Absolute distances to lower and upper box coordinates
    vec3 tLower = (p0 - rayOrigin)*invRaydir);
    vec3 tUpper = (p1 - rayOrigin)*invRaydir);
    // The four t-intervals (for x-/y-/z-slabs, and ray p(t))
    vec4 tMins = (min(tLower,tUpper), rayTmin);
    vec4 tMaxes = (max(tLower,tUpper), rayTmax);
    // Easy to remember: ``max of mins, and min of maxes''
    real tBoxMin = max_component(tMins);
    real tBoxMax = min_component(tMaxes);
    return tBoxMin <= tBoxMax;
  }
```
注意，只要底层硬件符合 IEEE 浮点规范，上述代码对含零分量的光线方向也能给出正确结果（解释见 Williams \[5\]）。需要提醒的是，对于光线原点位于盒子上、且光线方向位于盒子某个面内的情形（此时会产生 NaN），上述代码会返回 false；如果不希望如此，就需要修改代码。

#heading(level: 2)[参考文献]
#refentry("[1]", [Áfra, A. T., Wald, I., Benthin, C., and Woop, S. Embree ray tracing kernels: Overview and new features. In ACM SIGGRAPH 2016 Talks, 52:1–52:2, 2016.])
#refentry("[2]", [Kay, T. L. and Kajiya, J. T. Ray tracing complex scenes. In Proceedings of SIGGRAPH, pages 269–278, 1986.])
#refentry("[3]", [Laine, S., Karras, T., and Aila, T. Megakernels considered harmful: Wavefront path tracing on GPUs. In Proceedings of the 5th High-Performance Graphics Conference, pages 137–143, 2013.])
#refentry("[4]", [Majercik, A., Crassin, C., Shirley, P., and McGuire, M. A ray-box intersection algorithm and efficient dynamic voxel rendering. Journal of Computer Graphics Techniques, 7(3):66–81, 2018.])
#refentry("[5]", [Williams, A., Barrus, S., Morley, R. K., and Shirley, P. An efficient and robust ray-box intersection algorithm. Journal of Graphics Tools, 10(1):49–54, 2005.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
