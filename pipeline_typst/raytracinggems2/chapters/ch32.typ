// 第 32 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(32, [用洛伦兹变换实现快速鲁棒的射线\/OBB 求交])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Rodolfo Sabino、Creto Augusto Vidal、Joaquim Bento Cavalcante-Neto、José Gilvan Rodrigues Maia　塞阿拉联邦大学（UFC）
]
#heading(level: 2)[摘要]
我们给出一种计算有向包围盒（OBB）的数值方法，以及一种基于 Lorentz 变换的鲁棒光线\/OBB 求交方法，并展示如何计算额外求交信息（法线、面 ID 与 UV 坐标）。在包围体层次中以 OBB 取代 AABB 可显著减少遍历步数。

#heading(level: 2)[32.1　引言]
轴对齐包围盒（AABB）是包围体（BV）表示的标准，源于长期研究与工业验证方案，并得到高效硬件加速光线求交算法的支持。但无论如何，AABB 在一般情况下未必紧致贴合。通过对光线变换玩些小技巧，我们几乎可以零代价“旋转”它们，让 AABB 变得更好：更贴合的有向包围盒（OBB）用变换矩阵编码，在求交前应用于光线。该编码可容纳多种线性操作，且矩阵几乎无须改动底层算法即可融入现代光线追踪管线；此外该方案可并行、无分支地完成求交测试。该方法有多种用途，这里探索光线变换在 OBB 包围体层次（BVH，见图 32-1）中的性质。为此，本章……

#fig([图 32-1], [用基于所提方法构建的 OBB BVH 渲染的 Breakfast Room。OBB 是比 AABB 更好的选择：前者能更紧致地包围物体（右下），并降低 BVH 遍历成本。], image("../figures/ch32_fig01.png", width: 11.98cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 32-1　Listing 32-1. 求交数据返回结构：由 t 参数化的交点、法线 n、面 f 与纹理坐标 uv；sNone 表示未命中。]
```
face f, and texture coordinates uv; sNone denotes a miss.
  struct SurfaceHit
  {
     float t;
     vec3 n;
     int f;
     vec2 uv;
  };
  const SurfaceHit sNone = SurfaceHit(-1.0,vec3(0.0),0,vec2(0.0));
```
……给出让该思路核心工作的基本配方，即如何构建 BVH 的包围体：我们建议用主成分分析（PCA）与 BVH 遍历，其中经过对变换后光线的 OBB 求交。

#heading(level: 2)[32.2　定义]
32.2　定义

可在诉诸昂贵对象求交前丢弃求交查询……

#heading(level: 2)[32.3　射线\/AABB 求交]
32.3　光线\/AABB 求交

#fig([图 32-2], [坐标系间的光线变换（蓝色与紫色箭头）。模型空间光线由 OBB 逆矩阵 M⁻¹\_OBB 映射到 AABB 空间，实际求交测试在那里进行。], image("../figures/ch32_fig02.png", width: 11.98cm))
每三个平面共享 Pmin 或 Pmax，法线沿 ±X、±Y、±Z 轴，因此式 32.1 的点积只作用于法线的非零坐标轴。例如对 n = +X：(Pmin – O) · \[1,0,0\] \/ (d · \[1,0,0\]) = (Pmin.x – O.x) \/ d.x。　(32.2)　于是六个平面的交可向量化为 tmin = (Pmin – O)\/d，tmax = (Pmax – O)\/d。　(32.3)　SIMD 硬件适合加速用于光线\/AABB 求交的平板算法 \[1, 9\]。给定 tmin 与 tmax，相对每对平行平面的 t 被排序为两组：一组 sc 含离光线更近的平面，另一组 sf 含更远的平面，最后检查 sc 与 sf 是否重叠。当最近与最远 t 集合不重叠（即 t0 \< t1）时有交点。算法概括为：sc = min(tmin, tmax)，sf = max(tmin, tmax)，　(32.4)　t0 = max(max(sc.x, sc.y), sc.z)，t1 = min(min(sf.x, sf.y), sf.z)，

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 32-2　基于平板算法 \[1,9\] 的射线\/AABB 求交函数。]
```
    SurfaceHit intersectRayAABB(vec3 ro,vec3 rd,vec3 pmin,vec3 pmax)
    {
       // Basic ray/AABB intersection (see Section 32.3)
       vec3 tmin = (pmin-ro)/rd;
       vec3 tmax = (pmax-ro)/rd;
       vec3 sc = min(tmin,tmax);
       vec3 sf = max(tmin,tmax);
       float t0 = max(max(sc.x,sc.y),sc.z);
       float t1 = min(min(sf.x,sf.y),sf.z);
       if(!(t0 <= t1 && t1 > 0.0)) return sNone;

       // Computing additional intersection data (see Section 32.5)
       // Normals
       vec3 n = -sign(rd)*step(sc.yzx,sc.xyz)*step(sc.zxy,sc.xyz);

       // Face ID
       int f = int(dot(abs(n),vec3(1,2,4)));
          f ^= int(any(greaterThan(n,vec3(0))));

       // Texture coordinates
       vec3 uv3 = ro+t0*rd;
       vec2 uv2 = 0.5+mix(uv3.xy,uv3.zz,abs(n.xy));
          uv2 = mix(uv2,vec2(1.0-uv2.x,uv2.y),max(n.x,max(n.y,-n.z)));

       return SurfaceHit(t0,n,f,uv2);
    }
```
其中若发生相交，t0 给出光线原点与 AABB 中交点间的有符号距离（清单 32-2）。注意该算法依赖标准浮点行为：除以零给出适当符号的无穷大；另一方面，只有非常特殊的情形（计算 tmin、tmax 时 0\/0）会产生 NaN（非数），典型发生在光线与盒表面相切时。由于 NaN 会通过 min()\/max() 传播，这类光线会被一致的 t0、t1 检查适当丢弃（清单 32-2 第 10 行）。

#heading(level: 2)[32.4　射线\/OBB 求交]
32.4　光线\/OBB 求交

用 M⁻¹\_OBB 把射线变换到 AABB 空间;把标准 AABB 空间定义为单位立方体……

#align(center, image("../figures/ch32_eq03.png", width: 9.19cm))
P′\_i = R^T(Pi – P)，V′min = min(P′)，V′max = max(P′)，V′center = (V′min + V′max) × 0.5，S = scale(V′max – V′min)，T = P + R V′center，M\_OBB = T R S。　(32.6)　该方法按特征向量基旋转顶点，再在该参考系中计算顶点 AABB。可确信由此得到紧致贴合的 OBB，但未必是最小盒配置 \[2\]。作为统计方法，PCA 依赖几何体的空间模式确定 OBB 轴：特征向量基跟随顶点密度。若网格中有相当比例顶点近似对齐，创建 OBB 时旋转部分会以该对角线为基，可通过忽略凸包外顶点来缓解。矩阵 M\_OBB 编码单位 AABB 到网格局部 OBB 的变换，故 M⁻¹\_OBB 把模型空间光线变换到单位 AABB 空间（图 32-2）。该矩阵还可编码进一步变换：给定模型实例矩阵 M\_inst，可用 M\_AABB = M⁻¹\_OBB M⁻¹\_inst 把世界空间光线变换到单位 AABB 空间：O′′ = M\_AABB O，d′′ = M\_AABB d。　(32.7)　最后把新光线 P′′(t) = O′′ + t d′′ 代入光线\/AABB 算法：#h(0pt, weak: true);intersectRayAABB#h(0pt, weak: true);(O′′, d′′, \[–0.5, –0.5, –0.5\], \[0.5, 0.5, 0.5\])。　(32.8)

网格中近似对齐顶点的部分,创建 OBB 时旋转部分……

所得 t 在世界空间有效，但法线可能需用 (M⁻¹\_AABB)^T 变换到世界空间。

#heading(level: 2)[32.5　计算附加求交数据]
32.5　计算额外求交数据

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 32-3　基于洛伦兹变换的射线\/OBB 求交函数。]
```
  SurfaceHit intersectRayOBB(vec3 ro,vec3 rd,mat4 m)
  {
     // invm can be precomputed.
     mat4 invm = inverse(m);

     // normal matrix used to transform AABB normals into OBB coordinates
     mat4 nm = transpose(invm);

     // ray transformation; rd does not need to be normalized.
     vec3 roPrime = (invm*vec4(ro,1)).xyz;
     vec3 rdPrime = (invm*vec4(rd,0)).xyz;

     SurfaceHit s = intersectRayAABB(roPrime,rdPrime,vec3(-0.5),vec3(0.5));
     if(s.t < 0.0) return s;

     s.n = normalize((nm*vec4(s.n,0)).xyz);
     return s;
  }
```
需用法线矩阵 N=(M′⁻¹\_OBB)^T 变换到模型空间……

#heading(level: 2)[32.6　结论]
我们提出一种基于光线变换的便捷光线\/OBB 求交方法。它构建在光线追踪硬件已有的光线\/AABB 算法上，只增加两次矩阵\/向量乘法成本，很适合基于实例的交互式图形管线：鲁棒快速，并有进一步优化 BVH 的潜力（图 32-3）。Wald 等人 \[8\] 用非常类似的方法给出了 GPU 加速 OBB 遍历的创造性实现。然而……

#fig([图 32-3], [不同模型用 AABB（左）与 OBB（右）时光线 BVH 遍历成本热图。渐变色表示光线投射过程中光线与包围体之间的求交查询次数，直到光线击中树底部的几何体。], image("../figures/ch32_fig04.png", width: 11.98cm))
#fig([图 32-4], [我们的实现支持剪切、非均匀缩放与镜像。], image("../figures/ch32_fig05.png", width: 12.47cm))
#note([两类 BVH 的表面积启发(SAH)比可用于论证较小 SAH 的 BVH 遍历成本更低。])
……Majercik 等人 \[4\] 给出了类似方法的当前最先进实现。两种方法都为未来硬件 OBB BVH 构建器迈进一步。此外，该方法不妨碍下一代图形技术对矩阵的创造性使用：它支持剪切、镜像、非均匀缩放等广泛变换，以及利用齐次坐标缩放（图 32-4）。我们在 Shadertoy \[5\] 提供了基于式 32.6 方法从网格构建 OBB 的实现代码，也提供光线\/AABB 求交（清单 32-2）、光线\/OBB 求交（清单 32-3）及求交数据结构实现。

#heading(level: 2)[参考文献]
#refentry("[1]", [Kay, T. L. and Kajiya, J. T. Ray tracing complex scenes. In Proceedings of the 13th Annual Conference on Computer Graphics and Interactive Techniques, SIGGRAPH ’86, pages 269–278, 1986. DOI: 10.1145\/15922.15916.])
#refentry("[2]", [Larsson, T. and Källberg, L. Fast computation of tight-fitting oriented bounding boxes. In E. Langyel, editor, Game Engine Gems 2, pages 1–20. CRC Press, 2011.])
#refentry("[3]", [Maia, J. G. R., Vidal, C. A., and Cavalcante-Neto, J. B. Efficient collision detection using transformation semantics. In S. Jacobs, editor, Game Programming Gems 7, pages 179–189. Charles River Media, 2008.])
#refentry("[4]", [Majercik, A., Crassin, C., Shirley, P., and McGuire, M. A ray-box intersection algorithm and efficient dynamic voxel rendering. Journal of Computer Graphics Techniques Vol, 7(3), 2018.])
#refentry("[5]", [nolcip. OBB construction using PCA. https:\/\/www.shadertoy.com\/view\/sdsGDM, March 18, 2021.])
#refentry("[6]", [nolcip. Transformed ray\/OBB. https:\/\/www.shadertoy.com\/view\/XtycDK, February 17, 2019.])
#refentry("[7]", [Shirley, P., Wald, I., Akenine-Möller, T., and Haines, E. What is a ray? In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, pages 15–19. Apress, 2019.])
#refentry("[8]", [Wald, I., Morrical, N., Zellmann, S., Ma, L., Usher, W., Huang, T., and Pascucci, V. Using hardware ray transforms to accelerate ray\/primitive intersections for long, thin primitive types. Proceedings of the ACM on Computer Graphics and Interactive Techniques (Proceedings of High Performance Graphics), 3(2):17:1–17:16, 2020. DOI: 10.1145\/3406179.])
#refentry("[9]", [Williams, A., Barrus, S., Morley, R. K., and Shirley, P. An efficient and robust ray-box intersection algorithm. In ACM SIGGRAPH 2005 Courses, 9–es, 2005. DOI: 10.1145\/1198555.1198748.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
